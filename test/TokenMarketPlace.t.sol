// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.35;

import {Test} from "forge-std/Test.sol";
import {TokenMarketPlace} from "../src/TokenMarketPlace.sol";
import {ERC20Mock} from "@openzeppelin/contracts/mocks/token/ERC20Mock.sol";

contract TokenMarketPlaceTest is Test {
    TokenMarketPlace public tokenMarketPlace;    //declaring a variable of type TokenMarketPlace (because solidity is not "loosely" typed)

    ERC20Mock public erc20Mock;

    function testWeatherTokenPriceIsInitialized () public {
        address owner = makeAddr("owner");
        erc20Mock = new ERC20Mock();

        tokenMarketPlace = new TokenMarketPlace(address(erc20Mock),owner);

       uint256 tokenPrice = tokenMarketPlace.TOKEN_PRICE();

        assertEq(tokenPrice,1 ether);
    }

   
}
