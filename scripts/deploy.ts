import { network } from "hardhat";

async function main() {
  /**
   * เชื่อมต่อกับ network ที่เลือกตอนรันคำสั่ง
   * เช่น --network amoy
   */
  const connection = await network.connect();
  const { ethers } = connection;

  /**
   * ดึง signer ตัวแรกจาก private key ที่ตั้งไว้ใน hardhat.config.ts
   */
  const [deployer] = await ethers.getSigners();

  console.log("กำลัง Deploy Smart Contract ด้วย Wallet:");
  console.log(deployer.address);

  /**
   * Deploy Contract ชื่อ EduChainCredentialRegistry
   * ชื่อนี้ต้องตรงกับชื่อ contract ในไฟล์ .sol
   */
  const contract = await ethers.deployContract("EduChainCredentialRegistry");

  await contract.waitForDeployment();

  const contractAddress = await contract.getAddress();

  console.log("Deploy สำเร็จ");
  console.log(`Contract Address: ${contractAddress}`);
  console.log('Network: amoy');
}

main().catch((error: unknown) => {
  console.error("Deploy ไม่สำเร็จ");
  console.error(error);
  process.exitCode = 1;
});
