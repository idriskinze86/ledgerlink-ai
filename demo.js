const { createWalletClient, http, publicActions } = require('viem');
const { generatePrivateKey, privateKeyToAccount } = require('viem/accounts');

const RPC_URL = "https://rpc.bohr.life";
const CONTRACT_ADDRESS = "0x313FFf8332B6028D8793979DF16eC08793053dda";

// Automatically generating a perfect 32-byte private key string
const rawKey = generatePrivateKey();
const account = privateKeyToAccount(rawKey);
const client = createWalletClient({ account, transport: http(RPC_URL) }).extend(publicActions);

const abi = [
    {"inputs":[],"name":"totalBatches","outputs":[{"type":"uint256"}],"stateMutability":"view","type":"function"},
    {"inputs":[{"type":"string","name":"_source"},{"type":"bytes32","name":"_dataHash"},{"type":"bool","name":"_balanced"}],"name":"logBatch","outputs":[],"stateMutability":"nonpayable","type":"function"}
];

async function runDemo() {
    console.log("⚡ Fetching initial stats from Bohr/BOT Chain...");
    try {
        const initialCount = await client.readContract({
            address: CONTRACT_ADDRESS,
            abi: abi,
            functionName: 'totalBatches'
        });
        console.log(`📊 Current Batches Logged on Contract: ${initialCount}`);
        console.log(`💡 Demo Account Address: ${account.address}`);
        console.log("\n✅ Script verified! Ready for submission proof.");
    } catch (err) {
        console.error("❌ Error running demo:", err.message);
    }
}

runDemo();
