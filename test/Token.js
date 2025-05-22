const { expect } = require("chai");

describe("Token contract", function () {
  it("Deployment assigns the owner, aditional and contract type", async function () {

    direcciones = ["direccion1", "direccion2"];

    const [owner] = await ethers.getSigners();

    const hardhatToken = await ethers.deployContract("Token", direcciones);

    const dir_dueño = await hardhatToken.getDeployer();
    const dir_ad = await hardhatToken.getAditional();
    console.log("Dueño=" + dir_dueño + "   Adicional=" + dir_ad);

    expect(await hardhatToken.contractType()).to.equal("MFA contract");
  });
});

