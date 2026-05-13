// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

/**
 * @title EduChainCredentialRegistry
 * @notice Smart Contract สำหรับบันทึกข้อมูลตรวจสอบเอกสารวุฒิการศึกษา
 *
 * สิ่งที่เก็บบน Blockchain:
 * - credentialId
 * - documentHash
 * - issuerAddress
 * - holderAddress
 * - issuerSignature
 * - timestamp
 *
 * สิ่งที่ไม่เก็บบน Blockchain:
 * - ไฟล์ PDF จริง
 * - ชื่อ-นามสกุล
 * - รหัสนักศึกษา
 * - ข้อมูลส่วนตัว
 * - Private Key
 */
contract EduChainCredentialRegistry {
    /**
     * โครงสร้างข้อมูล Credential ที่เก็บบน Blockchain
     */
    struct CredentialRecord {
        string credentialId;
        string documentHash;
        address issuerAddress;
        address holderAddress;
        string issuerSignature;
        uint256 timestamp;
        bool exists;
    }

    /**
     * mapping สำหรับค้นหาข้อมูล Credential ด้วย credentialId
     */
    mapping(string => CredentialRecord) private credentials;

    /**
     * Event ใช้สำหรับบันทึก log เมื่อมีการลงทะเบียน Credential ใหม่
     * Backend จะใช้ transactionHash และ blockNumber จาก Transaction Receipt ไปเก็บใน Database
     */
    event CredentialRegistered(
        string credentialId,
        string documentHash,
        address indexed issuerAddress,
        address indexed holderAddress,
        uint256 timestamp
    );

    /**
     * บันทึกข้อมูล Credential ลง Blockchain
     */
    function registerCredential(
        string memory credentialId,
        string memory documentHash,
        address holderAddress,
        string memory issuerSignature
    ) external {
        require(bytes(credentialId).length > 0, "Credential ID is required");
        require(bytes(documentHash).length > 0, "Document hash is required");
        require(holderAddress != address(0), "Holder address is required");
        require(!credentials[credentialId].exists, "Credential already exists");

        credentials[credentialId] = CredentialRecord({
            credentialId: credentialId,
            documentHash: documentHash,
            issuerAddress: msg.sender,
            holderAddress: holderAddress,
            issuerSignature: issuerSignature,
            timestamp: block.timestamp,
            exists: true
        });

        emit CredentialRegistered(
            credentialId,
            documentHash,
            msg.sender,
            holderAddress,
            block.timestamp
        );
    }

    /**
     * ดึงข้อมูล Credential จาก Blockchain
     */
    function getCredential(
        string memory credentialId
    )
        external
        view
        returns (
            string memory,
            string memory,
            address,
            address,
            string memory,
            uint256
        )
    {
        require(credentials[credentialId].exists, "Credential does not exist");

        CredentialRecord memory record = credentials[credentialId];

        return (
            record.credentialId,
            record.documentHash,
            record.issuerAddress,
            record.holderAddress,
            record.issuerSignature,
            record.timestamp
        );
    }

    /**
     * ตรวจสอบว่า Credential นี้ถูกบันทึกบน Blockchain แล้วหรือยัง
     */
    function credentialExists(
        string memory credentialId
    ) external view returns (bool) {
        return credentials[credentialId].exists;
    }
}