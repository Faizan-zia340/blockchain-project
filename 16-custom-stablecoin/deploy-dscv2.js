// Assignment 16 — DSCEngineV2 Sepolia deploy (MetaMask Account 2)
// Flow: DSC deploy -> Engine implementation deploy -> ERC1967 proxy + initialize
// -> DSC ownership proxy ko -> 0.01 WETH deposit -> 5 DSC mint (fee $1 owner ko)

require("dotenv").config();
const { ethers } = require("ethers");
const fs = require("fs");

async function main() {
  const provider = new ethers.JsonRpcProvider(process.env.SEPOLIA_RPC_URL);
  const wallet = new ethers.Wallet(process.env.PRIVATE_KEY, provider);
  console.log("Deployer:", wallet.address);

  const wethAddress = process.env.WETH_ADDRESS || "0x41a9DE0Acd58a09119B206ef3A2aBBF4ba9Cd98b"; // assignment 14 WETH
  const feedAddress = process.env.PRICE_FEED_ADDRESS || "0x694AA1769357215DE4FAC081bf1f309aDC325306"; // Sepolia ETH/USD

  const weth = new ethers.Contract(
    wethAddress,
    ["function approve(address spender, uint256 amount) returns (bool)", "function balanceOf(address) view returns (uint256)"],
    wallet
  );
  const wethBal = await weth.balanceOf(wallet.address);
  console.log("WETH balance:", ethers.formatEther(wethBal));
  if (wethBal < ethers.parseEther("0.01")) throw new Error("WETH kam hai, 0.01 chahiye");

  let nonce = await provider.getTransactionCount(wallet.address, "pending");

  const dscJson = JSON.parse(fs.readFileSync("out/DecentralizedStableCoin.sol/DecentralizedStableCoin.json", "utf8"));
  const dscFactory = new ethers.ContractFactory(dscJson.abi, dscJson.bytecode, wallet);
  const dsc = await dscFactory.deploy({ nonce: nonce++ });
  await dsc.waitForDeployment();
  const dscAddress = await dsc.getAddress();
  console.log("DSC deployed:", dscAddress);

  const engineJson = JSON.parse(fs.readFileSync("out/DSCEngineV2.sol/DSCEngineV2.json", "utf8"));
  const oracleJson = JSON.parse(fs.readFileSync("out/OracleLib.sol/OracleLib.json", "utf8"));
  const oracleFactory = new ethers.ContractFactory(oracleJson.abi, oracleJson.bytecode, wallet);
  const oracle = await oracleFactory.deploy({ nonce: nonce++ });
  await oracle.waitForDeployment();
  const oracleAddress = (await oracle.getAddress()).toLowerCase().slice(2);
  console.log("OracleLib deployed:", await oracle.getAddress());
  let engineBytecode = engineJson.bytecode.object.replace(/^0x/, "");
  for (const fileRefs of Object.values(engineJson.bytecode.linkReferences)) {
    for (const libRefs of Object.values(fileRefs)) {
      for (const ref of libRefs) {
        engineBytecode = engineBytecode.slice(0, ref.start * 2) + oracleAddress + engineBytecode.slice(ref.start * 2 + 40);
      }
    }
  }
  const engineFactory = new ethers.ContractFactory(engineJson.abi, "0x" + engineBytecode, wallet);
  const engineImpl = await engineFactory.deploy({ nonce: nonce++ });
  await engineImpl.waitForDeployment();
  const implAddress = await engineImpl.getAddress();
  console.log("DSCEngineV2 implementation:", implAddress);

  const initData = engineFactory.interface.encodeFunctionData("initialize", [
    [wethAddress],
    [feedAddress],
    dscAddress,
    wallet.address,
  ]);
  const proxyJson = JSON.parse(fs.readFileSync("out/ERC1967Proxy.sol/ERC1967Proxy.json", "utf8"));
  const proxyFactory = new ethers.ContractFactory(proxyJson.abi, proxyJson.bytecode, wallet);
  const proxy = await proxyFactory.deploy(implAddress, initData, { nonce: nonce++ });
  await proxy.waitForDeployment();
  const proxyAddress = await proxy.getAddress();
  console.log("DSCEngineV2 proxy:", proxyAddress);

  const engine = new ethers.Contract(proxyAddress, engineJson.abi, wallet);

  const txOwn = await dsc.transferOwnership(proxyAddress, { nonce: nonce++ });
  await txOwn.wait();
  console.log("DSC ownership -> proxy");

  const ownerWethBefore = await weth.balanceOf(wallet.address);
  const txAppr = await weth.approve(proxyAddress, ethers.parseEther("0.01"), { nonce: nonce++ });
  await txAppr.wait();
  const txDep = await engine.depositCollateral(wethAddress, ethers.parseEther("0.01"), { nonce: nonce++ });
  await txDep.wait();
  console.log("0.01 WETH deposited");

  const txMint = await engine.mintDsc(ethers.parseEther("5"), { nonce: nonce++ });
  await txMint.wait();
  console.log("5 DSC minted");

  const ownerWethAfter = await weth.balanceOf(wallet.address);
  console.log("Fee (owner WETH barha):", ethers.formatEther(ownerWethAfter - ownerWethBefore + ethers.parseEther("0.01")));
  console.log("DSC balance:", ethers.formatEther(await dsc.balanceOf(wallet.address)));
  console.log("DONE — DSCEngineV2 Sepolia par live hai");
}

main().catch((e) => {
  console.error("FAILED:", e.message || e);
  process.exit(1);
});
