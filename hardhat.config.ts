import "dotenv/config";
import hardhatToolboxMochaEthersPlugin from "@nomicfoundation/hardhat-toolbox-mocha-ethers";
import { defineConfig } from "hardhat/config";

const AMOY_RPC_URL = process.env.AMOY_RPC_URL;
const PRIVATE_KEY = process.env.PRIVATE_KEY;

/**
 * ตรวจสอบว่ามีการตั้งค่า RPC URL หรือยัง
 */
if (!AMOY_RPC_URL) {
  throw new Error("กรุณาตั้งค่า AMOY_RPC_URL ในไฟล์ .env");
}

/**
 * ตรวจสอบว่ามีการตั้งค่า Private Key หรือยัง
 */
if (!PRIVATE_KEY) {
  throw new Error("กรุณาตั้งค่า PRIVATE_KEY ในไฟล์ .env");
}

export default defineConfig({
  plugins: [hardhatToolboxMochaEthersPlugin],

  solidity: {
    version: "0.8.28",
  },

  networks: {
    /**
     * Network สำหรับ Deploy ไป Polygon Amoy Testnet
     */
    amoy: {
      type: "http",
      chainType: "l1",
      url: AMOY_RPC_URL,
      accounts: [PRIVATE_KEY],
      chainId: 80002,
    },
  },
});
