require("@nomicfoundation/hardhat-toolbox");
require("dotenv").config();

/** @type import('hardhat/config').HardhatUserConfig */
module.exports = {
  solidity: {
    version: "0.8.24",
    settings: {
      evmVersion: "cancun",
    },
  },
  networks: {
    ...(process.env.RPC_URL && process.env.PRIVATE_KEY
      ? {
          polygon: {
            url: process.env.RPC_URL,
            accounts: [process.env.PRIVATE_KEY],
            chainId: 137,
          },
        }
      : {}),
  },
  etherscan: {
    apiKey: process.env.POLYGONSCAN_API_KEY,
  },
};
