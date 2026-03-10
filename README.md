# Soulbound Token (SBT) Identity

This repository provides a professional-grade Solidity implementation for Soulbound Tokens. Unlike standard NFTs, SBTs cannot be sold or transferred, making them ideal for representing "souls" in a decentralized society.

### Use Cases
* **Educational Credentials:** Non-transferable diplomas or certificates.
* **KYC/Identity:** Proof of personhood or verified status.
* **DAO Reputation:** Governance power based on historical participation rather than capital.



### Core Mechanism
The contract overrides the `transferFrom` and `safeTransferFrom` functions to revert whenever a transfer is attempted. Only the issuer can mint tokens, and only the "soul" (owner) can burn them if they wish to remove the credential.

### Features
* **Non-Transferable:** Permanent attachment to the recipient's wallet.
* **Metadata Support:** Compatible with standard NFT marketplaces for display purposes.
* **Burnable:** Optional functionality for the owner to "unbind" the token.

### License
MIT
