const { ethers } = require("ethers");
require("dotenv").config();

const sourceAbi = ["event TransferInitiated(uint256 indexed transferId,address indexed sender,address indexed receiver,uint256 amount,uint256 destinationChainId)"];
const destinationAbi = [
  "function processedTransfers(uint256) view returns (bool)",
  "function completeTransfer(uint256,address,uint256)"
];

async function main() {
  const sourceProvider = new ethers.JsonRpcProvider(process.env.SOURCE_RPC_URL);
  const destinationProvider = new ethers.JsonRpcProvider(process.env.DESTINATION_RPC_URL);
  const relayer = new ethers.Wallet(process.env.RELAYER_PRIVATE_KEY || process.env.PRIVATE_KEY, destinationProvider);
  const sourceBridge = new ethers.Contract(process.env.SOURCE_BRIDGE, sourceAbi, sourceProvider);
  const destinationBridge = new ethers.Contract(process.env.DESTINATION_BRIDGE, destinationAbi, relayer);

  console.log("Relayer sun raha hai:", relayer.address);
  sourceBridge.on("TransferInitiated", async (transferId, sender, receiver, amount, destinationChainId, event) => {
    console.log("Source transfer mila:", transferId.toString(), event.log.transactionHash);
    if (await destinationBridge.processedTransfers(transferId)) {
      console.log("Pehle se processed hai, skip");
      return;
    }
    const tx = await destinationBridge.completeTransfer(transferId, receiver, amount);
    console.log("Destination tx:", tx.hash);
    await tx.wait();
    console.log("Destination mint complete:", transferId.toString());
  });
}

main().catch((error) => { console.error(error); process.exit(1); });
