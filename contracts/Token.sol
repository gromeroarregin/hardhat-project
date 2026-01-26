pragma solidity ^0.8.0;

contract Token {
    bytes32 public constant contract_type = "MFA contract"; //keccak256 es parte de solidity, transforma en bytes32
    address public immutable owner;                                    //Se reciben como strings
    address public immutable aditional;
    /**
     * Contract initialization.
     */
    constructor(address dir_owner, address dir_ad) {
        owner = dir_owner;
        aditional = dir_ad;
    }


    /**
     * Read only function to retrieve the token balance of a given account.
     *
     * The `view` modifier indicates that it doesn't modify the contract's
     * state, which allows us to call it without executing a transaction.
     */
    
    //Getters generados automaticamente al ser public
}

