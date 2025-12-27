const hre = require("hardhat");
const { network } = hre;

async function main() {
  console.log("🚀 Network:", network.name);
  console.log("🆔 Chain ID:", network.config.chainId);

  const [deployer] = await hre.ethers.getSigners();
  console.log("👤 Deployer:", deployer.address);

  // 1️⃣ Deploy AuthorizationManager FIRST
  const AuthManager = await hre.ethers.getContractFactory("AuthorizationManager");
  const authManager = await AuthManager.deploy();
  await authManager.waitForDeployment();

  const authManagerAddress = await authManager.getAddress();
  console.log("🔐 AuthorizationManager deployed at:", authManagerAddress);

  // 2️⃣ Deploy SecureVault WITH auth manager address
  const Vault = await hre.ethers.getContractFactory("SecureVault");
  const vault = await Vault.deploy(authManagerAddress);
  await vault.waitForDeployment();

  const vaultAddress = await vault.getAddress();
  console.log("🏦 SecureVault deployed at:", vaultAddress);
}

main().catch((error) => {
  console.error("❌ Deployment failed:", error);
  process.exit(1);
});
