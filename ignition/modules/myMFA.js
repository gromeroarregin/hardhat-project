const { buildModule } = require("@nomicfoundation/hardhat-ignition/modules");

module.exports = buildModule("myMFA", (m) => {
  const myMFA = m.contract("Token", ["0x56a9e712A3190A18d28585619ECCcc8C770c54BC", "0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266"]);

  //m.call(myMFA, "contract_type", []);

  return { myMFA };
});