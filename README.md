## Comandos de test

npx hardhat compile

npx hardhat test



## Comandos de Despliegue

npx hardhat node
npx hardhat node –hostname


npx hardhat ignition visualize ./ignition/modules/<file>.js

npx hardhat ignition deploy ignition/modules/<file>.js --network localhost
npx hardhat ignition deploy ignition/modules/myMFA.js --network localhost