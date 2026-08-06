// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.35;

import {Test} from "forge-std/Test.sol";
import {TokenMarketPlace} from "../src/TokenMarketPlace.sol";
import {ERC20Mock} from "@openzeppelin/contracts/mocks/token/ERC20Mock.sol";

import {console} from "forge-std/console.sol";

contract TokenMarketPlaceTest is Test {
    TokenMarketPlace public tokenMarketPlace;    //declaring a variable of type TokenMarketPlace (because solidity is not "loosely" typed)

    ERC20Mock public erc20Mock;

     error TokenMarketPlace_ZeroNumberOfTokens(uint256 numberOfTokens);

    function setUp() public{
        address owner = makeAddr("owner");
        erc20Mock = new ERC20Mock();

        tokenMarketPlace = new TokenMarketPlace(address(erc20Mock),owner); //almost deploying a contract
        
        erc20Mock.mint(address(tokenMarketPlace),1000);

    }

    function testBuyTokensFromMarketPlace () public {
        //"AAA" pattern

        //ARRANGE
        uint256 tokensToBuy = 2;
        uint256 tokenPrice = tokenMarketPlace.TOKEN_PRICE();
        uint256 totalPriceToPay = tokensToBuy*tokenPrice;//2 eth
        uint256 tokenMarketPlaceEthBalanceBefore = address(tokenMarketPlace).balance; //0
        address buyer = makeAddr("buyer");

        //ACT
        vm.prank(buyer);
        vm.deal(buyer, 10 ether);
        tokenMarketPlace.buyTokensFromMarketPlace{value: totalPriceToPay}(tokensToBuy); //This Call was done by TokenMarketPlaceTest and the tokens were transfer to this address

        console.log(erc20Mock.balanceOf(buyer));
        
        uint256 tokenMarketPlaceEthBalanceAfter = address(tokenMarketPlace).balance;//2 eth

        // console.log(tokenMarketPlaceEthBalanceAfter);

        //ASSERT
        assertEq(tokenMarketPlaceEthBalanceAfter-tokenMarketPlaceEthBalanceBefore, totalPriceToPay);// (2-0 = 2) assertEq[2==2]??
        

    }

    function test_RevertsWhenNumberOfTokensToBuyFromMarketPlaceIsZero() public{

        uint256 tokensToBuy = 0;
   
        address buyer = makeAddr("buyer");

        
        vm.prank(buyer);
        vm.deal(buyer, 10 ether);

        vm.expectRevert(abi.encodeWithSelector(TokenMarketPlace_ZeroNumberOfTokens.selector,1));
        tokenMarketPlace.buyTokensFromMarketPlace{value: 1 ether}(tokensToBuy); 
    }

   
}
