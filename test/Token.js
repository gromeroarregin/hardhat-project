const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("Token contract", function () {
  it("Deployment assigns the owner, aditional and contract type", async function () {

    direcciones = ["0x56a9e712A3190A18d28585619ECCcc8C770c54BC", "0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266"];

    const [owner] = await ethers.getSigners();

    const hardhatToken = await ethers.deployContract("Token", direcciones);

    const dir_dueño = await hardhatToken.getDeployer();
    const dir_ad = await hardhatToken.getAditional();
    console.log("Dueño=" + dir_dueño + "   Adicional=" + dir_ad);

    const ctype = ethers.decodeBytes32String(await hardhatToken.contractType());

    console.log("Tipo de contracto = " + ctype);

    expect(ctype).to.equal("MFA contract");
  });
});

