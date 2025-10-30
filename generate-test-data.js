// Main script to generate test data for Remix testing
const helpers = require('./test-helpers');
const { readFileSync, writeFileSync } = require('fs');
const path = require('path');
const snarkjs = require('snarkjs');

async function generateCommitment() {
    const args = process.argv.slice(2);
    
    if (args.length < 4) {
        console.log('Usage: node generate-test-data.js commitment <privateKey> <nullifier> <raffleId>');
        console.log('\nExample:');
        console.log('  node generate-test-data.js commitment 123456 789012 1');
        process.exit(1);
    }
    
    const privateKey = BigInt(args[1]);
    const nullifier = BigInt(args[2]);
    const raffleId = BigInt(args[3]);
    
    try {
        const commitment = await helpers.calculateCommitment(privateKey, nullifier, raffleId);
        console.log('\n=== Commitment for deposit ===');
        console.log(commitment);
        console.log('\nCopy this value to use in the deposit function');
    } catch (error) {
        console.error('Error:', error.message);
        console.error('\nMake sure snarkjs is installed: npm install snarkjs');
        process.exit(1);
    }
}

async function generateFullProof() {
    const args = process.argv.slice(2);
    
    if (args.length < 2) {
        console.log('Usage: node generate-test-data.js proof <input.json>');
        console.log('\nThe input.json should contain:');
        console.log('{');
        console.log('  "root": "root_hash",');
        console.log('  "raffleId": "raffle_id",');
        console.log('  "winnerIndexBits": ["bit0", "bit1", ...],');
        console.log('  "privateKey": "private_key",');
        console.log('  "nullifier": "nullifier_value",');
        console.log('  "pathElements": ["elem0", "elem1", ...],');
        console.log('  "pathIndices": ["idx0", "idx1", ...],');
        console.log('  "recipient": "recipient_address"');
        console.log('}');
        process.exit(1);
    }
    
    const inputPath = args[1];
    const wasmPath = path.join(__dirname, 'raffle_js', 'raffle.wasm');
    const zkeyPath = path.join(__dirname, 'raffle_0001.zkey');
    const wtnsPath = path.join(__dirname, 'witness.wtns');
    const proofPath = path.join(__dirname, 'proof.json');
    
    try {
        console.log('1. Generating witness...');
        await helpers.generateWitness(inputPath, wtnsPath);
        
        console.log('2. Generating proof...');
        const proofData = await helpers.generateProof(wtnsPath, zkeyPath, proofPath);
        
        console.log('3. Formatting for Remix...');
        const formatted = helpers.formatProofForRemix(proofData);
        
        // Read input to get recipient
        const input = JSON.parse(readFileSync(inputPath, 'utf8'));
        
        console.log('\n=== Data for claimPrize function ===\n');
        console.log('Copy these values to Remix:\n');
        console.log('_pA:');
        console.log(JSON.stringify(formatted.pA, null, 2));
        console.log('\n_pB:');
        console.log(JSON.stringify(formatted.pB, null, 2));
        console.log('\n_pC:');
        console.log(JSON.stringify(formatted.pC, null, 2));
        console.log('\n_pubSignals:');
        console.log(JSON.stringify(formatted.pubSignals, null, 2));
        console.log('\nrecipient:');
        console.log('"' + input.recipient + '"');
        
        // Save formatted proof
        const formattedPath = path.join(__dirname, 'proof-formatted.json');
        writeFileSync(formattedPath, JSON.stringify({
            ...formatted,
            recipient: input.recipient
        }, null, 2));
        console.log(`\nFormatted proof saved to: ${formattedPath}`);
        
    } catch (error) {
        console.error('Error:', error.message);
        console.error('\nMake sure:');
        console.error('1. snarkjs is installed: npm install snarkjs');
        console.error('2. Input JSON file is valid');
        console.error('3. All required files exist (wasm, zkey)');
        process.exit(1);
    }
}

async function createExampleInput() {
    console.log('Creating example input.json file...\n');
    
    // Example values - user should replace with real values
    const exampleInput = {
        "root": "1234567890123456789012345678901234567890123456789012345678901234",
        "raffleId": "1",
        "winnerIndexBits": [
            "0", "0", "0", "0", "0", "0", "0", "0", "0", "0",
            "0", "0", "0", "0", "0", "0", "0", "0", "0", "0"
        ],
        "privateKey": "1234567890123456789012345678901234567890123456789012345678901234",
        "nullifier": "9876543210987654321098765432109876543210987654321098765432109876",
        "pathElements": [
            "1111111111111111111111111111111111111111111111111111111111111111",
            "2222222222222222222222222222222222222222222222222222222222222222",
            "3333333333333333333333333333333333333333333333333333333333333333",
            "4444444444444444444444444444444444444444444444444444444444444444",
            "5555555555555555555555555555555555555555555555555555555555555555",
            "6666666666666666666666666666666666666666666666666666666666666666",
            "7777777777777777777777777777777777777777777777777777777777777777",
            "8888888888888888888888888888888888888888888888888888888888888888",
            "9999999999999999999999999999999999999999999999999999999999999999",
            "1010101010101010101010101010101010101010101010101010101010101010",
            "2020202020202020202020202020202020202020202020202020202020202020",
            "3030303030303030303030303030303030303030303030303030303030303030",
            "4040404040404040404040404040404040404040404040404040404040404040",
            "5050505050505050505050505050505050505050505050505050505050505050",
            "6060606060606060606060606060606060606060606060606060606060606060",
            "7070707070707070707070707070707070707070707070707070707070707070",
            "8080808080808080808080808080808080808080808080808080808080808080",
            "9090909090909090909090909090909090909090909090909090909090909090",
            "1234567890123456789012345678901234567890123456789012345678901234",
            "9876543210987654321098765432109876543210987654321098765432109876"
        ],
        "pathIndices": [
            "0", "0", "0", "0", "0", "0", "0", "0", "0", "0",
            "0", "0", "0", "0", "0", "0", "0", "0", "0", "0"
        ],
        "recipient": "0x1234567890123456789012345678901234567890"
    };
    
    const examplePath = path.join(__dirname, 'input-example.json');
    writeFileSync(examplePath, JSON.stringify(exampleInput, null, 2));
    
    console.log(`Example input saved to: ${examplePath}`);
    console.log('\n⚠️  IMPORTANT: Replace all values with real data from your Merkle tree!');
    console.log('\nYou need:');
    console.log('- root: Merkle tree root');
    console.log('- raffleId: ID of the raffle');
    console.log('- winnerIndexBits: Binary representation of winner index (20 bits for 20 levels)');
    console.log('- privateKey: Your private key');
    console.log('- nullifier: Random nullifier value');
    console.log('- pathElements: Sibling nodes along Merkle path (20 elements)');
    console.log('- pathIndices: Direction bits for each level (20 elements, 0 or 1)');
    console.log('- recipient: Address to receive the prize');
}

async function main() {
    const command = process.argv[2];
    
    if (!command) {
        console.log(`
Usage: node generate-test-data.js <command> [args...]

Commands:
  commitment <privateKey> <nullifier> <raffleId>
    Calculate commitment hash for deposit function
    
  proof <input.json>
    Generate zk-SNARK proof for claimPrize function
    
  example
    Create example input.json file with placeholder values
    
Examples:
  node generate-test-data.js commitment 123456 789012 1
  node generate-test-data.js example
  node generate-test-data.js proof input.json
        `);
        process.exit(1);
    }
    
    try {
        switch (command) {
            case 'commitment':
                await generateCommitment();
                break;
            case 'proof':
                await generateFullProof();
                break;
            case 'example':
                await createExampleInput();
                break;
            default:
                console.error(`Unknown command: ${command}`);
                process.exit(1);
        }
    } catch (error) {
        console.error('Error:', error.message);
        process.exit(1);
    }
}

main().catch(console.error);
