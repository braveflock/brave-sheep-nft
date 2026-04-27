// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/token/common/ERC2981.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract BraveSheepNFT is ERC721URIStorage, ERC2981, Ownable {
    uint256 private _nextTokenId;

    /// @param royaltyReceiver address that receives royalties
    /// @param royaltyFeeBps royalty in basis points (e.g. 500 = 5%)
    constructor(address royaltyReceiver, uint96 royaltyFeeBps)
        ERC721("BraveSheepNFT", "BRAVESHEEP")
        Ownable(msg.sender)
    {
        _nextTokenId = 1;
        _setDefaultRoyalty(royaltyReceiver, royaltyFeeBps);
    }

    function safeMint(address to, string calldata uri) external onlyOwner {
        uint256 tokenId = _nextTokenId;
        _nextTokenId++;
        _safeMint(to, tokenId);
        _setTokenURI(tokenId, uri);
    }

    /// @notice Update the default royalty. Only owner.
    function setDefaultRoyalty(address receiver, uint96 feeBps) external onlyOwner {
        _setDefaultRoyalty(receiver, feeBps);
    }

    // Required override: both ERC721 and ERC2981 implement supportsInterface
    function supportsInterface(bytes4 interfaceId)
        public
        view
        override(ERC721URIStorage, ERC2981)
        returns (bool)
    {
        return super.supportsInterface(interfaceId);
    }
}
