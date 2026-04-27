const { ethers } = require("hardhat");

async function main() {
  const [deployer] = await ethers.getSigners();
  console.log("Deploying with account:", deployer.address);

  // 100 bps = 1% royalty.
  const ROYALTY_RECEIVER = deployer.address;
  const ROYALTY_BPS = 100;

  const BraveSheepNFT = await ethers.getContractFactory("BraveSheepNFT");
  const contract = await BraveSheepNFT.deploy(ROYALTY_RECEIVER, ROYALTY_BPS);
  await contract.waitForDeployment();

  const address = await contract.getAddress();
  console.log("BraveSheepNFT deployed to:", address);
}

main().catch((err) => {
  console.error(err);
  process.exitCode = 1;
});
