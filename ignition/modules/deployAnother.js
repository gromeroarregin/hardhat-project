const { buildModule } = require("@nomicfoundation/hardhat-ignition/modules");

module.exports = buildModule("deployAnother", (m) => {
  const cont = m.contract("noMFA");

  m.call(cont, "contractTypee", []);

  return { cont };
});