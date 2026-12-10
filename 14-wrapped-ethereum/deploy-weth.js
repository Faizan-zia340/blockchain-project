// script/deploy-weth.js
// WETH9 ko Sepolia par deploy karta hai, MetaMask Account 2 ki key se (.env se)
// Phir 0.01 ETH deposit kar ke WETH leta hai
// .env mein SEPOLIA_RPC_URL aur PRIVATE_KEY hone chahiye (values chat mein kabhi nahi)

require("dotenv").config();
const { ethers } = require("ethers");
const fs = require("fs");
const path = require("path");

async function main() {
  const provider = new ethers.JsonRpcProvider(process.env.SEPOLIA_RPC_URL);
  const wallet = new ethers.Wallet(process.env.PRIVATE_KEY, provider);
  console.log("Deployer:", wallet.address);

  const artifact = JSON.parse(
    fs.readFileSync(path.join(__dirname, "../out/WETH9.sol/WETH9.json"), "utf8")
  );

  const Factory = new ethers.ContractFactory(artifact.abi, artifact.bytecode.object, wallet);
  const weth = await Factory.deploy();
  await weth.waitForDeployment();
  const addr = await weth.getAddress();
  console.log("WETH9 deployed:", addr);

  const depositTx = await weth.deposit({
    value: ethers.parseEther("0.01"),
    nonce: await provider.getTransactionCount(wallet.address, "latest"),
  });
  await depositTx.wait();
  console.log("Deposit tx:", depositTx.hash);

  const bal = await weth.balanceOf(wallet.address);
  console.log("WETH balance:", ethers.formatEther(bal), "WETH");
  console.log("DONE — WETH9 Sepolia par live hai.");
}

main().catch((err) => {
  console.error("ERROR:", err);
  process.exit(1);
});
