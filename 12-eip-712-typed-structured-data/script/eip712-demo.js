// EIP-712 payment demo. Pehle forge build, phir alag terminal mein anvil.
const { ethers } = require("ethers");
const fs = require("fs");
const path = require("path");

async function main() {
  const provider = new ethers.JsonRpcProvider("http://127.0.0.1:8545");
  const signer = await provider.getSigner(0);
  const signerAddress = await signer.getAddress();
  const recipient = await provider.getSigner(1).then((s) => s.getAddress());
  const amount = ethers.parseEther("100");

  const artifact = JSON.parse(
    fs.readFileSync(path.join(__dirname, "../out/EIP712Verify.sol/EIP712Verify.json"), "utf8")
  );
  const factory = new ethers.ContractFactory(artifact.abi, artifact.bytecode.object, signer);
  const verifier = await factory.deploy();
  await verifier.waitForDeployment();
  const verifierAddress = await verifier.getAddress();

  const domain = {
    name: "FaizyPayment",
    version: "1",
    chainId: 31337,
    verifyingContract: verifierAddress,
  };
  const types = {
    Payment: [
      { name: "recipient", type: "address" },
      { name: "amount", type: "uint256" },
    ],
  };
  const value = { recipient, amount };
  const signature = await signer.signTypedData(domain, types, value);
  const sig = ethers.Signature.from(signature);

  console.log("EIP712Verify deployed:", verifierAddress);
  console.log("Verify sahi payment:", await verifier.verify(signerAddress, recipient, amount, sig.v, sig.r, sig.s));
  console.log("Verify ghalat amount:", await verifier.verify(signerAddress, recipient, amount + 1n, sig.v, sig.r, sig.s));
  console.log("Recovered signer:", await verifier.recoverSigner(recipient, amount, sig.v, sig.r, sig.s));
}

main().catch((error) => {
  console.error(error);
  process.exit(1);
});
