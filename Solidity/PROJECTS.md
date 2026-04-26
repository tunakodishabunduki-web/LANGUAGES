# Solidity Projects (15) - from beginner to pro

Note: Solidity requires a healthy toolchain (`solc` + Foundry/Hardhat). Use this list as a roadmap.

## L1 (Foundations)
1) Hello Contract
- Goal: store and read a string
- Steps: state var, constructor, getter
- Done: simple tests

2) Counter
- Goal: increment/decrement
- Steps: access control, events, tests
- Done: handles underflow/overflow safely

3) Simple Token (ERC20)
- Goal: mint/transfer
- Steps: use OpenZeppelin, tests
- Done: correct balances

4) Faucet
- Goal: drip tokens with rate limit
- Steps: cooldown, events, tests
- Done: prevents abuse

5) Voting
- Goal: create proposals and vote
- Steps: snapshot rules, events, tests
- Done: clear finalization

## L2 (Security + Patterns)
6) Escrow
- Goal: buyer/seller escrow
- Steps: state machine, timeouts, tests
- Done: no stuck funds

7) MultiSig Wallet
- Goal: N-of-M approvals
- Steps: propose/approve/execute, tests
- Done: replay protection

8) NFT (ERC721)
- Goal: mint and transfer
- Steps: metadata, access control, tests
- Done: correct ownership

9) Auction
- Goal: highest-bid wins
- Steps: refunds, time windows, tests
- Done: no reentrancy

10) Upgradeable Contract (basic)
- Goal: proxy upgrade pattern
- Steps: storage layout, tests
- Done: safe upgrade procedure

## L3 (Professional)
11) Staking Contract
- Goal: stake tokens for rewards
- Steps: accounting, edge cases, tests
- Done: correct reward math

12) Payment Splitter
- Goal: split revenue among recipients
- Steps: pull payments, tests
- Done: avoids rounding traps

13) Oracle Consumer (mock)
- Goal: read external data
- Steps: interface, mock oracle, tests
- Done: handles missing data

14) Gas Optimization Pass
- Goal: reduce gas cost
- Steps: measure, optimize, verify
- Done: document tradeoffs

15) Security Review Project
- Goal: full audit-style checklist
- Steps: threat model, invariants, fuzzing
- Done: write a mini audit report

