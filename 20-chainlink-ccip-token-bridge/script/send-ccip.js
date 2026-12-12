const { ethers } = require("ethers");
require("dotenv").config();

const SEPOLIA_ROUTER = "0x0BF3dE8c5D3e8A2B34D2BEeB17ABfCeBaf363A59";
const SEPOLIA_LINK = "0x779877A7B0D9E8603169DdbD7836e478b4624789";
const SEPOLIA_CCIP_BNM = "0xFd57b4ddBf88a4e07fF4e34C487b99af2Fe82a05";
const AMOY_SELECTOR = 16281711391670634445n;

const erc20Abi = [
  "function balanceOf(address) view returns (uint256)",
  "function approve(address,uint256) returns (bool)",
  "function drip(address) external"
];
const routerAbi = [
  "function getFee(uint64,tuple(bytes receiver,bytes data,tuple(address token,uint256 amount)[] tokenAmounts,address feeToken,bytes extraArgs)) view returns (uint256)",
  "function ccipSend(uint64,tuple(bytes receiver,bytes data,tuple(address token,uint256 amount)[] tokenAmounts,address feeToken,bytes extraArgs)) payable returns (bytes32)"
];

async function main() {
  const provider = new ethers.JsonRpcProvider(process.env.SEPOLIA_RPC_URL);
  const wallet = new ethers.Wallet(process.env.PRIVATE_KEY, provider);
  const receiver = process.env.CCIP_RECEIVER || wallet.address;
  const amount = ethers.parseEther(process.env.CCIP_AMOUNT || "0.1");
  const token = new ethers.Contract(SEPOLIA_CCIP_BNM, erc20Abi, wallet);
  const link = new ethers.Contract(SEPOLIA_LINK, erc20Abi, wallet);
  const router = new ethers.Contract(SEPOLIA_ROUTER, routerAbi, wallet);

  if ((await token.balanceOf(wallet.address)) < amount) {
    console.log("CCIP-BnM kam hai, drip le raha hoon");
    await (await token.drip(wallet.address)).wait();
  }

  const extraArgs = ethers.concat([
    "0x97a657c9",
    ethers.AbiCoder.defaultAbiCoder().encode(["uint256"], [0])
  ]);
  const message = {
    receiver: ethers.AbiCoder.defaultAbiCoder().encode(["address"], [receiver]),
    data: "0x",
    tokenAmounts: [{ token: SEPOLIA_CCIP_BNM, amount }],
    feeToken: SEPOLIA_LINK,
    extraArgs
  };
  const fee = await router.getFee(AMOY_SELECTOR, message);
  console.log("Receiver:", receiver);
  console.log("Amount:", ethers.formatEther(amount), "CCIP-BnM");
  console.log("Fee:", ethers.formatEther(fee), "LINK");
  if ((await link.balanceOf(wallet.address)) < fee) throw new Error("LINK fee ke liye balance kam hai");

  await (await token.approve(SEPOLIA_ROUTER, amount)).wait();
  await (await link.approve(SEPOLIA_ROUTER, fee)).wait();
  const tx = await router.ccipSend(AMOY_SELECTOR, message);
  console.log("Source tx:", tx.hash);
  const receipt = await tx.wait();
  console.log("Confirmed block:", receipt.blockNumber);
  console.log("CCIP Explorer par source tx ya message ID se destination trace karo");
}

main().catch((error) => { console.error(error); process.exit(1); });
