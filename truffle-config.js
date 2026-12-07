require("dotenv").config();
const HDWalletProvider = require("@truffle/hdwallet-provider");

const { PRIVATE_KEY, SEPOLIA_RPC_URL } = process.env;

module.exports = {
  networks: {
    // Local Ganache (unchanged workflow)
    development: { host: "127.0.0.1", port: 7545, network_id: "5777" },

    // Public Ethereum testnet
    sepolia: {
      provider: () => new HDWalletProvider({ privateKeys: [PRIVATE_KEY], providerOrUrl: SEPOLIA_RPC_URL }),
      network_id: 11155111,
      confirmations: 2,      // wait for 2 blocks before recording the deployment
      timeoutBlocks: 200,
      skipDryRun: true,
    },
  },
  compilers: { solc: { version: "0.8.19", settings: { optimizer: { enabled: true, runs: 200 } } } },
};
