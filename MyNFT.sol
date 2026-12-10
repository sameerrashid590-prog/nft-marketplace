// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts@5.4.0/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts@5.4.0/access/Ownable.sol";

contract MyNFT is ERC721, Ownable {

    uint256 public nextTokenId;

    constructor()
        ERC721("MSR Marketplace NFT", "MSR_MNFT")
        Ownable(msg.sender)
    {}

    function mintNFT(address to)
        external
        onlyOwner
        returns (uint256)
    {
        uint256 tokenId = nextTokenId;

        nextTokenId++;

        _safeMint(to, tokenId);

        return tokenId;
    }
}
