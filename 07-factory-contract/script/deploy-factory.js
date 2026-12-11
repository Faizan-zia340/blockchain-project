const { ethers } = require("ethers");
const fs = require("fs");
const path = require("path");
require("dotenv").config();

async function main() {
  const provider = new ethers.JsonRpcProvider(process.env.SEPOLIA_RPC_URL);
  const wallet = new ethers.Wallet(process.env.PRIVATE_KEY, provider);
  const a = JSON.parse(fs.readFileSync(path.join(__dirname, "../out/KirdarFactory.sol/KirdarFactory.json"), "utf8"));
  const factory = new ethers.ContractFactory(a.abi, a.bytecode.object, wallet);
  const kirdarFactory = await factory.deploy();
  await kirdarFactory.waitForDeployment();
  console.log("KirdarFactory:", await kirdarFactory.getAddress());

  const tx = await kirdarFactory.createProject({
    tokenName: "Faizy Token",
    tokenSymbol: "FAIZY",
    tokenSupply: 1000000,
    shopStock: 100000,
    nftName: "Kirdar NFT",
    nftSymbol: "KIRDAR",
    nftPrice: 5
  });
  console.log("Create project tx:", tx.hash);
  await tx.wait();
  const project = await kirdarFactory.getCreatorProject(wallet.address, 0);
  console.log("Creator:", project.creator);
  console.log("Token:", project.token);
  console.log("NFT:", project.nft);
  console.log("Shop:", project.shop);
}

main().catch((error) => { console.error(error); process.exit(1); });
