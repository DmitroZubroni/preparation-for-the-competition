// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {ERC20, ERC20Votes, EIP712, IVotes} from "./ERC20Bundle.sol";


contract ProfiCoin is ERC20Votes {

    constructor(address tom, address ben, address rick, address jack) ERC20("ProfiCoin", "Profi") EIP712("ProfiCoin", "1") {
        _mint(tom, 25_000 * 10 ** 12);
        _mint(ben, 25_000 * 10 ** 12);
        _mint(rick, 25_000 * 10 ** 12);
        _mint(jack, 25_000 * 10 ** 12);
    }

    function decimals() public view virtual override returns(uint8) {
        return 12;
    }

    function transfer(address from, address to, uint amount) public {
        _transfer(from, to, amount);
    }
}


contract RTKCoin is ERC20Votes {

    constructor() ERC20("RTKCoin", "RTK") EIP712("RTKCoin", "1") {}

    uint constant maxSuply = 20_000_001;

    function decimals() public view virtual override returns(uint8) {
        return 12;
    }

    function transfer(address from, address to, uint amount) public {
        _transfer(from, to, amount);
    }

    function price() public pure returns(uint) {
        return 1000000 wei;
    }

    function mint(address from, uint amount) public {
        require(maxSuply > totalSupply() + amount, "Exceeds max supply");
        _mint(from, amount);
    }
}