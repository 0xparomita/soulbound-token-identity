// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title SoulboundToken
 * @dev Implementation of a non-transferable ERC721 token.
 */
contract SoulboundToken is ERC721URIStorage, Ownable {
    uint256 private _nextTokenId;

    event Minted(address indexed to, uint256 indexed tokenId, string uri);

    constructor(string memory name, string memory symbol) 
        ERC721(name, symbol) 
        Ownable(msg.sender) 
    {}

    /**
     * @notice Issue a new Soulbound Token to a specific address.
     * @param to The address receiving the credential.
     * @param uri The metadata URI (IPFS/Arweave).
     */
    function safeMint(address to, string memory uri) public onlyOwner {
        uint256 tokenId = _nextTokenId++;
        _safeMint(to, tokenId);
        _setTokenURI(tokenId, uri);
        emit Minted(to, tokenId, uri);
    }

    /**
     * @dev Override transfer functions to disable trading/transferring.
     */
    function transferFrom(address from, address to, uint256 tokenId) public virtual override {
        revert("SoulboundToken: Transfer failed. Tokens are non-transferable.");
    }

    function safeTransferFrom(address from, address to, uint256 tokenId, bytes memory data) public virtual override {
        revert("SoulboundToken: Transfer failed. Tokens are non-transferable.");
    }

    /**
     * @notice Allows the holder to burn (delete) their own token.
     */
    function burn(uint256 tokenId) public {
        require(ownerOf(tokenId) == msg.sender, "SoulboundToken: Only the owner can burn this token.");
        _burn(tokenId);
    }
}
