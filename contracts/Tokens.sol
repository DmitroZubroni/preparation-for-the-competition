// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;    

import {ERC20, ERC20Votes, EIP712, IVotes} from "./ERC20Bundle.sol";

contract ProfiCoin is ERC20Votes {

    //определяем навзвание токенав и выпускаем токен для пользователей
    constructor(address tom, address ben, address rick, address jack) ERC20("ProfiCoin", "Profi") EIP712("ProfiCoin", "1") {
        _mint(tom, 25_000 * 10 ** 12);
        _mint(ben, 25_000 * 10 ** 12);
        _mint(rick, 25_000 * 10 ** 12);
        _mint(jack, 25_000 * 10 ** 12);
    }

    // возвращает количество знаков после запятой
    function decimals() public view virtual override returns(uint8) {
        return 12;
    }

    // функция перевода токенов
    function transfer(address from, address to, uint amount) public {
        _transfer(from, to, amount);
    }
}


contract RTKCoin is ERC20Votes {

    constructor() ERC20("RTKCoin", "RTK") EIP712("RTKCoin", "1") {}

    function decimals() public view virtual override returns(uint8) {
        return 12;
    }

    function transfer(address from, address to, uint amount) public {
        _transfer(from, to, amount);
    }

    // максимальное неизменное занчение выпуска токенов
    uint constant maxSupply = 20_000_001 * 10 ** 12;

    // функция выпуска токенов с учётом ограничений
    function mint(address from, uint amount) public {
        require(maxSupply > totalSupply() + amount);
        _mint(from, amount);
    }

    // фукнкция возвращающая цену токена 
    function price() public pure returns ( uint ) {
        return 1 ether;
    }
}