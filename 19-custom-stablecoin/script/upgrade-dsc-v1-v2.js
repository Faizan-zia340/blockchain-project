// Assignment 19 Sepolia proof: deploy V1 fee free, open a position,
// upgrade the same proxy to V2, then mint again and pay the $1 fee to treasury.
require("dotenv").config();
const { ethers } = require("ethers");
const fs = require("fs");

const artifact = (name) => JSON.parse(fs.readFileSync(`out/${name}.sol/${name}.json`, "utf8"));

async function deployLinked(name, wallet, oracleAddress, nonce) {
  const json = artifact(name);
  let bytecode = json.bytecode.object.replace(/^0x/, "");
  for (const fileRefs of Object.values(json.bytecode.linkReferences || {})) {
    for (const libRefs of Object.values(fileRefs)) {
      for (const ref of libRefs) {
        bytecode = bytecode.slice(0, ref.start * 2) + oracleAddress + bytecode.slice(ref.start * 2 + 40);
      }
    }
  }
  const factory = new ethers.ContractFactory(json.abi, "0x" + bytecode, wallet);
  const contract = await factory.deploy({ nonce });
  await contract.waitForDeployment();
  return { contract, factory, json };
}

async function main() {
  const provider = new ethers.JsonRpcProvider(process.env.SEPOLIA_RPC_URL);
  const wallet = new ethers.Wallet(process.env.PRIVATE_KEY, provider);
  const treasury = process.env.TREASURY_ADDRESS;
  const wethAddress = process.env.WETH_ADDRESS;
  const feedAddress = process.env.PRICE_FEED_ADDRESS || "0x694AA1769357215DE4FAC081bf1f309aDC325306";
  if (!treasury || !wethAddress) throw new Error("TREASURY_ADDRESS and WETH_ADDRESS are required in .env");
  console.log("Wallet:", wallet.address);
  console.log("Treasury:", treasury);

  const weth = new ethers.Contract(wethAddress, [
    "function approve(address,uint256) returns (bool)",
    "function balanceOf(address) view returns (uint256)",
    "function deposit() payable",
  ], wallet);
  const need = ethers.parseEther("0.02");
  const balance = await weth.balanceOf(wallet.address);
  if (balance < need) {
    const tx = await weth.deposit({ value: need - balance });
    await tx.wait();
    console.log("Wrapped ETH to reach 0.02 WETH");
  }

  let nonce = await provider.getTransactionCount(wallet.address, "pending");
  const dscJson = artifact("DecentralizedStableCoin");
  const dsc = await new ethers.ContractFactory(dscJson.abi, dscJson.bytecode, wallet).deploy({ nonce: nonce++ });
  await dsc.waitForDeployment();
  console.log("DSC:", await dsc.getAddress());

  const oracleJson = artifact("OracleLib");
  const oracle = await new ethers.ContractFactory(oracleJson.abi, oracleJson.bytecode, wallet).deploy({ nonce: nonce++ });
  await oracle.waitForDeployment();
  const oracleAddress = (await oracle.getAddress()).toLowerCase().slice(2);
  console.log("OracleLib:", await oracle.getAddress());

  const v1 = await deployLinked("DSCEngineV1", wallet, oracleAddress, nonce++);
  console.log("DSCEngineV1 implementation:", await v1.contract.getAddress());
  const initData = v1.factory.interface.encodeFunctionData("initialize", [[wethAddress], [feedAddress], await dsc.getAddress(), wallet.address]);
  const proxyJson = artifact("ERC1967Proxy");
  const proxy = await new ethers.ContractFactory(proxyJson.abi, proxyJson.bytecode, wallet).deploy(await v1.contract.getAddress(), initData, { nonce: nonce++ });
  await proxy.waitForDeployment();
  const proxyAddress = await proxy.getAddress();
  console.log("Proxy:", proxyAddress);

  await (await dsc.transferOwnership(proxyAddress, { nonce: nonce++ })).wait();
  const engineV1 = new ethers.Contract(proxyAddress, v1.json.abi, wallet);
  await (await weth.approve(proxyAddress, need, { nonce: nonce++ })).wait();
  await (await engineV1.depositCollateral(wethAddress, need, { nonce: nonce++ })).wait();
  const treasuryBefore = await weth.balanceOf(treasury);
  await (await engineV1.mintDsc(ethers.parseEther("5"), { nonce: nonce++ })).wait();
  console.log("V1 position: collateral", ethers.formatEther(await engineV1.getCollateralBalanceOfUser(wallet.address, wethAddress)), "WETH");
  console.log("V1 debt:", ethers.formatEther((await engineV1.getAccountInformation(wallet.address))[0]), "DSC");
  console.log("Treasury fee after V1 mint:", ethers.formatEther((await weth.balanceOf(treasury)) - treasuryBefore), "WETH");

  const v2 = await deployLinked("DSCEngineV2", wallet, oracleAddress, nonce++);
  console.log("DSCEngineV2 implementation:", await v2.contract.getAddress());
  const engineV2 = new ethers.Contract(proxyAddress, v2.json.abi, wallet);
  const upgradeData = v2.factory.interface.encodeFunctionData("initializeV2", [treasury]);
  await (await engineV2.upgradeToAndCall(await v2.contract.getAddress(), upgradeData, { nonce: nonce++ })).wait();
  console.log("Upgraded same proxy:", proxyAddress);
  console.log("After upgrade collateral:", ethers.formatEther(await engineV2.getCollateralBalanceOfUser(wallet.address, wethAddress)), "WETH");
  console.log("After upgrade debt:", ethers.formatEther((await engineV2.getAccountInformation(wallet.address))[0]), "DSC");
  console.log("Treasury set:", await engineV2.getTreasury());

  await (await engineV2.mintDsc(ethers.parseEther("1"), { nonce: nonce++ })).wait();
  console.log("Treasury fee after V2 mint:", ethers.formatEther((await weth.balanceOf(treasury)) - treasuryBefore), "WETH");
  console.log("Final collateral:", ethers.formatEther(await engineV2.getCollateralBalanceOfUser(wallet.address, wethAddress)), "WETH");
  console.log("Final debt:", ethers.formatEther((await engineV2.getAccountInformation(wallet.address))[0]), "DSC");
  console.log("DSC balance:", ethers.formatEther(await dsc.balanceOf(wallet.address)));
  console.log("DONE Assignment 19 Sepolia V1 to V2 treasury proof");
}

main().catch((e) => {
  console.error("FAILED:", e.shortMessage || e.message || e);
  process.exit(1);
});
