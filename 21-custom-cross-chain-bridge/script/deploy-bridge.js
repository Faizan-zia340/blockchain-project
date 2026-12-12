const { ethers } = require("ethers");
const fs = require("fs");
const path = require("path");
require("dotenv").config();

function artifact(name) {
  return JSON.parse(fs.readFileSync(path.join(__dirname, `../out/${name}.sol/${name}.json`), "utf8"));
}

async function deploy(name, wallet, args = []) {
  const a = artifact(name);
  const factory = new ethers.ContractFactory(a.abi, a.bytecode.object, wallet);
  const contract = await factory.deploy(...args);
  await contract.waitForDeployment();
  console.log(name + ":", await contract.getAddress());
  return contract;
}

async function main() {
  const mode = process.argv[2];
  if (mode !== "source" && mode !== "destination") throw new Error("Usage: node deploy-bridge.js source|destination");
  const rpc = mode === "source" ? process.env.SOURCE_RPC_URL : process.env.DESTINATION_RPC_URL;
  const key = mode === "source" ? process.env.PRIVATE_KEY : (process.env.RELAYER_PRIVATE_KEY || process.env.PRIVATE_KEY);
  const provider = new ethers.JsonRpcProvider(rpc);
  const wallet = new ethers.Wallet(key, provider);
  const token = await deploy("BridgeToken", wallet);
  const bridge = mode === "source"
    ? await deploy("SourceBridge", wallet, [await token.getAddress()])
    : await deploy("DestinationBridge", wallet, [await token.getAddress(), wallet.address]);
  await (await token.setBridge(await bridge.getAddress())).wait();
  if (mode === "source") await (await token.mint(wallet.address, ethers.parseEther("100"))).wait();
  console.log("Mode:", mode);
  console.log("Wallet:", wallet.address);
}

main().catch((error) => { console.error(error); process.exit(1); });
