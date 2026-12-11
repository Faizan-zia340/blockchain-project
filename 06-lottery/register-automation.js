// Chainlink Automation upkeep register karta hai Sepolia USDC raffle ke liye.
// .env mein SEPOLIA_RPC_URL aur PRIVATE_KEY (Account 2) chahiye.
// Wallet mein kam se kam 1 LINK hona chahiye.
require("dotenv").config();
const { ethers } = require("ethers");

const LINK = "0x779877A7B0D9E8603169DdbD7836e478b4624789";
const REGISTRAR = "0xb0E49c5D0d05cbc241d68c05BC5BA1d1B7B72976";
const RAFFLE = "0xb774ca39F65182bb79ba43ddD4D9c1D5482CaC4E";
const AMOUNT = ethers.parseEther("1");

const LINK_ABI = [
  "function balanceOf(address) view returns (uint256)",
  "function approve(address,uint256) returns (bool)",
];
const REGISTRAR_ABI = [
  "function registerUpkeep((string name,bytes encryptedEmail,address upkeepContract,uint32 gasLimit,address adminAddress,uint8 triggerType,bytes checkData,bytes triggerConfig,bytes offchainConfig,uint96 amount) requestParams) returns (uint256)",
];

async function main() {
  const provider = new ethers.JsonRpcProvider(process.env.SEPOLIA_RPC_URL);
  const wallet = new ethers.Wallet(process.env.PRIVATE_KEY, provider);
  const link = new ethers.Contract(LINK, LINK_ABI, wallet);
  const registrar = new ethers.Contract(REGISTRAR, REGISTRAR_ABI, wallet);

  const balance = await link.balanceOf(wallet.address);
  console.log("Wallet:", wallet.address);
  console.log("LINK balance:", ethers.formatEther(balance));
  if (balance < AMOUNT) throw new Error("Kam se kam 1 LINK chahiye");

  const params = {
    name: "Faizy USDC Raffle",
    encryptedEmail: "0x",
    upkeepContract: RAFFLE,
    gasLimit: 500000,
    adminAddress: wallet.address,
    triggerType: 0,
    checkData: "0x",
    triggerConfig: "0x",
    offchainConfig: "0x",
    amount: AMOUNT,
  };

  console.log("LINK approve ho raha hai...");
  await (await link.approve(REGISTRAR, AMOUNT)).wait();

  const upkeepId = await registrar.registerUpkeep.staticCall(params);
  console.log("Upkeep ID:", upkeepId.toString());

  console.log("Upkeep register ho raha hai...");
  const tx = await registrar.registerUpkeep(params);
  console.log("Tx:", tx.hash);
  await tx.wait();
  console.log("DONE. Automation upkeep register ho gaya.");
}

main().catch((error) => {
  console.error(error);
  process.exit(1);
});
