const { buildModule } = require("@nomicfoundation/hardhat-ignition/modules");

module.exports = buildModule("myMFA2", (m) => {
  const myMFA = m.contract("Token", ["0xdD2FD4581271e230360230F9337D5c0430Bf44C0", "0x8626f6940E2eb28930eFb4CeF49B2d1F2C9C1199"]);

  //m.call(myMFA, "contract_type", []);

  return { myMFA };
});