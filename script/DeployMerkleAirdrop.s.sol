//SPDX-License-Identifier: MIT

pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";
import {MerkleAirdrop} from "../src/MerkleAirdrop.sol";
import {AirdropToken} from "../src/AirdropToken.sol";
import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract DeployMerkleAirdrop is Script {
    bytes32 private s_merkleRoot = 0xaa5d581231e596618465a56aa0f5870ba6e20785fe436d5bfb82b08662ccc7c4;
    uint256 private s_amoutToTransfer = 4 * 25 * 1e18;

    function deployMerkleAirdrop() public returns (MerkleAirdrop, AirdropToken) {
        vm.startBroadcast();
        AirdropToken airdropToken = new AirdropToken();
        MerkleAirdrop merkleAirdrop = new MerkleAirdrop(s_merkleRoot, IERC20(address(airdropToken)));
        airdropToken.mint(airdropToken.owner(), s_amoutToTransfer);
        airdropToken.transfer(address(merkleAirdrop), s_amoutToTransfer);
        vm.stopBroadcast();
        return (merkleAirdrop, airdropToken);
    }

    function run() external returns (MerkleAirdrop, AirdropToken) {
        (MerkleAirdrop merkleAirdrop, AirdropToken airdropToken) = deployMerkleAirdrop();
        return (merkleAirdrop, airdropToken);
    }
}
