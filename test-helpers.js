// Helper functions for testing the raffle circuit
// This file provides utilities to calculate commitments and generate proofs

const snarkjs = require('snarkjs');
const { readFileSync, writeFileSync } = require('fs');
const path = require('path');
const wc = require('./raffle_js/witness_calculator.js');

/**
 * Calculate commitment using the same logic as the circuit
 * Commitment = Poseidon(Poseidon(privateKey, nullifier), raffleId)
 */
async function calculateCommitment(privateKey, nullifier, raffleId) {
    try {
        // First hash: Poseidon(privateKey, nullifier)
        const firstHash = snarkjs.poseidon([privateKey, nullifier]);
        
        // Commitment: Poseidon(firstHash, raffleId)
        const commitment = snarkjs.poseidon([firstHash, raffleId]);
        
        return commitment.toString();
    } catch (error) {
        throw new Error(`Error calculating commitment: ${error.message}`);
    }
}

/**
 * Calculate nullifier hash
 * NullifierHash = Poseidon(nullifier, raffleId)
 */
async function calculateNullifierHash(nullifier, raffleId) {
    try {
        const nullifierHash = snarkjs.poseidon([nullifier, raffleId]);
        return nullifierHash.toString();
    } catch (error) {
        throw new Error(`Error calculating nullifier hash: ${error.message}`);
    }
}

/**
 * Generate witness file from input JSON
 */
async function generateWitness(inputJson, outputWtns) {
    const wasmPath = path.join(__dirname, 'raffle_js', 'raffle.wasm');
    const wasmBuffer = readFileSync(wasmPath);
    const input = JSON.parse(readFileSync(inputJson, 'utf8'));
    
    const witnessCalculator = await wc(wasmBuffer);
    const wtnsBuffer = await witnessCalculator.calculateWTNSBin(input, 0);
    
    writeFileSync(outputWtns, wtnsBuffer);
    console.log(`Witness generated: ${outputWtns}`);
}

/**
 * Generate proof using snarkjs
 */
async function generateProof(wtnsPath, zkeyPath, outputProof) {
    const { proof, publicSignals } = await snarkjs.groth16.prove(zkeyPath, wtnsPath);
    
    const proofData = {
        pi_a: proof.pi_a,
        pi_b: proof.pi_b,
        pi_c: proof.pi_c,
        publicSignals: publicSignals
    };
    
    writeFileSync(outputProof, JSON.stringify(proofData, null, 2));
    console.log(`Proof generated: ${outputProof}`);
    
    return proofData;
}

/**
 * Format proof for Remix/Solidity
 * Solidity expects B array in different format
 */
function formatProofForRemix(proofData) {
    const pA = [
        proofData.pi_a[0],
        proofData.pi_a[1]
    ];
    
    // Note: Solidity expects pi_b in different order
    // pi_b[0] = [x2, x1], pi_b[1] = [y2, y1]
    const pB = [
        [proofData.pi_b[0][1], proofData.pi_b[0][0]],
        [proofData.pi_b[1][1], proofData.pi_b[1][0]]
    ];
    
    const pC = [
        proofData.pi_c[0],
        proofData.pi_c[1]
    ];
    
    return {
        pA,
        pB,
        pC,
        pubSignals: proofData.publicSignals.map(s => s.toString())
    };
}

/**
 * Convert number to string array for Remix
 * Remix expects uint256[] which is array of strings
 */
function toRemixArray(arr) {
    return arr.map(x => x.toString());
}

module.exports = {
    calculateCommitment,
    calculateNullifierHash,
    generateWitness,
    generateProof,
    formatProofForRemix,
    toRemixArray
};

