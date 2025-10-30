pragma circom 2.1.6;

include "circomlib/circuits/poseidon.circom";

// Switches the position of two input values based on a selector bit
// When s = 0: out[0] = in[0], out[1] = in[1] (no swap)
// When s = 1: out[0] = in[1], out[1] = in[0] (swap)
template SwitchPosition() {
    signal input in[2];
    signal input s;          // Selector bit: 0 or 1
    signal output out[2];

    // Constraint ensures s is a binary value (0 or 1)
    s*(1 - s) === 0;
    // Conditional swap based on selector bit
    out[0] <== (in[1] - in[0]) * s + in[0];
    out[1] <== (in[0] - in[1]) * s + in[1];
}

// Computes a commitment hash and nullifier hash for a raffle entry
// The commitment is used as a leaf in the Merkle tree
// The nullifier hash prevents double-spending of the same entry
template CommitmentHasher() {
    signal input privateKey;
    signal input nullifier;
    signal input raffleId;
    signal output commitment;
    signal output nullifierHash;

    // First hash: Poseidon(privateKey, nullifier)
    component firstHash = Poseidon(2);
    firstHash.inputs[0] <== privateKey;
    firstHash.inputs[1] <== nullifier;

    // Commitment: Poseidon(firstHash, raffleId)
    // This is the leaf value in the Merkle tree
    component c = Poseidon(2);
    c.inputs[0] <== firstHash.out;
    c.inputs[1] <== raffleId;
    commitment <== c.out;

    // Nullifier hash: Poseidon(nullifier, raffleId)
    // Used to prevent double-spending without revealing the nullifier
    component nh = Poseidon(2);
    nh.inputs[0] <== nullifier;
    nh.inputs[1] <== raffleId;
    nullifierHash <== nh.out;
}

// Proves that the winner knows a valid entry in the raffle Merkle tree
// Verifies Merkle path from leaf to root using Sparse Merkle Tree (SMT) structure
template ProveWinner(levels) {
    signal input root;
    signal input raffleId;
    signal input winnerIndexBits[levels];

    signal input privateKey;
    signal input nullifier;
    signal input pathElements[levels];  // Sibling nodes along the Merkle path
    signal input pathIndices[levels];   // Direction bits for each level (0 = left, 1 = right)
    signal input recipient;

    signal output nullifierHash;
    signal output recipientBinding;

    signal leaf;
    
    // Compute the commitment (leaf) and nullifier hash
    component ch = CommitmentHasher();
    ch.privateKey <== privateKey;
    ch.nullifier  <== nullifier;
    ch.raffleId   <== raffleId;
    leaf <== ch.commitment;
    nullifierHash <== ch.nullifierHash;

    // Recipient binding: Poseidon(nullifierHash, recipient)
    // Binds the proof to a specific recipient address
    component rb = Poseidon(2);
    rb.inputs[0] <== nullifierHash;
    rb.inputs[1] <== recipient;
    recipientBinding <== rb.out;

    // Merkle path verification components
    component sel[levels];           // Switchers to order siblings correctly
    component h[levels];              // Poseidon hashers for each level
    signal computedPath[levels];     // Computed path from leaf to root

    // Verify Merkle path level by level
    for (var i = 0; i < levels; i++) {
        // Ensure path indices match the winner's index bits
        pathIndices[i] === winnerIndexBits[i];

        // Switch positions to order sibling nodes correctly based on path direction
        sel[i] = SwitchPosition();
        // Left input: current node (leaf at level 0, or parent hash for i > 0)
        sel[i].in[0] <== (i == 0) ? leaf : computedPath[i - 1];
        // Right input: sibling node from the provided path
        sel[i].in[1] <== pathElements[i];
        // Selector: direction bit (0 = left child, 1 = right child)
        sel[i].s    <== pathIndices[i];

        // Hash the ordered sibling pair to get the parent node
        h[i] = Poseidon(2);
        h[i].inputs[0] <== sel[i].out[0];
        h[i].inputs[1] <== sel[i].out[1];
        computedPath[i] <== h[i].out;
    }

    // Verify that the computed root matches the provided root
    root === computedPath[levels - 1];

}

// Main component: Proves a winner for a raffle with 20 levels (supports up to 2^20 entries)
component main { public [root, raffleId, winnerIndexBits] } = ProveWinner(20);