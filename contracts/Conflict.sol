pragma solidity ^0.8.0;

contract Conflict {
    string public name = "Another Hardhat contract";
    string public contract_type = "Another contract";
    string public owner;
    string public aditional;
    /**
     * Contract initialization.
     */
    constructor(string memory dir_owner, string memory dir_ad) {
        owner = dir_owner;
        aditional = dir_ad;
    }


    /**
     * Read only function to retrieve the token balance of a given account.
     *
     * The `view` modifier indicates that it doesn't modify the contract's
     * state, which allows us to call it without executing a transaction.
     */
    function contractType () external view returns (string memory) {
        return contract_type;
    }

    function getDeployer () external view returns (string memory) {
        return owner;
    }

    function getAditional () external view returns (string memory) {
        return aditional;
    }
}

