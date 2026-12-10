// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts@5.4.0/token/ERC20/ERC20.sol";

contract MyToken is ERC20 {
    constructor() ERC20("Marketplace Token", "MSR_MKT") {
        _mint(msg.sender, 1000 * 10 ** decimals());
    }
}
