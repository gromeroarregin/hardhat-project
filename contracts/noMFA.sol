pragma solidity ^0.8.0;

contract noMFA {
    string public name = "Not an MFA Contract";
    string public contract_type = "Not MFA";
    /**
     * Contract initialization.
     */
    constructor() {
    }


    /**
     * Read only function to retrieve the token balance of a given account.
     *
     * The `view` modifier indicates that it doesn't modify the contract's
     * state, which allows us to call it without executing a transaction.
     */
    function contractTypee () external view returns (string memory) {
        return contract_type;
    }
}

