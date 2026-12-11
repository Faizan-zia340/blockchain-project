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
  const provider = new ethers.JsonRpcProvider(process.env.SEPOLIA_RPC_URL);
  const wallet = new ethers.Wallet(process.env.PRIVATE_KEY, provider);
  const token = await deploy("FaizyToken", wallet);
  const nft = await deploy("LearnERC721", wallet);
  const shop = await deploy("TokenToNFT", wallet, [await token.getAddress(), await nft.getAddress()]);
  await (await token.mint(wallet.address, ethers.parseEther("1000000"))).wait();
  await (await token.transfer(await shop.getAddress(), ethers.parseEther("100000"))).wait();
  await (await nft.transferOwnership(await shop.getAddress())).wait();
  console.log("Shop stock:", ethers.formatEther(await token.balanceOf(await shop.getAddress())), "FAIZY");
  console.log("NFT owner shop hai:", (await nft.owner()) === (await shop.getAddress()));
}

main().catch((error) => { console.error(error); process.exit(1); });
