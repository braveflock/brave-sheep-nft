// Usage: npx hardhat run scripts/mint.js --network polygon
//   CONTRACT_ADDRESS=0x... TOKEN_URI=ipfs://... npx hardhat run scripts/mint.js --network polygon

const { ethers } = require("hardhat");

async function main() {
  const contractAddress = process.env.CONTRACT_ADDRESS;
  const tokenURI = process.env.TOKEN_URI;
  const recipient = process.env.RECIPIENT || (await ethers.getSigners())[0].address;

  if (!contractAddress) throw new Error("Missing CONTRACT_ADDRESS env var");
  if (!tokenURI) throw new Error("Missing TOKEN_URI env var");

  const BraveSheepNFT = await ethers.getContractFactory("BraveSheepNFT");
  const contract = BraveSheepNFT.attach(contractAddress);

  const tx = await contract.safeMint(recipient, tokenURI);
  const receipt = await tx.wait();
  console.log(`Minted to ${recipient} | tx: ${receipt.hash}`);
}

main().catch((err) => {
  console.error(err);
  process.exitCode = 1;
});
