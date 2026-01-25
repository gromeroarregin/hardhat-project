pragma solidity ^0.8.0;

contract Conflict {
    bytes32 public constant contract_type = keccak256("Another Contract"); //keccak256 es parte de solidity, transforma en bytes32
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
    function contractType () external view returns (bytes32) {     //Pure no puede leer estados, variables o constantes
        return contract_type;
    }

    function getDeployer () external view returns (address) {
        return owner;
    }

    function getAditional () external view returns (address) {
        return aditional;
    }
}

