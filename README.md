# Tempo TIP-20 Reward Test

This repository contains my test of the TIP-20 reward system on the Tempo Moderato testnet.

## Network
Tempo Moderato Testnet  
Chain ID: 42431

## Contract
TempoTIP20Reward.sol

Features:
- TIP-20 compatible token
- Reward opt-in
- Reward distribution
- Reward claiming

---

## Test scenario

### Step 1 — Deploy token
Token deployed via Remix with parameters:

- Name: ModeratoRewardUSD
- Symbol: mrUSD
- Decimals: 6
- Initial supply: 1,000,000,000

---

### Step 2 — Opt-in to rewards
Called:

setRewardRecipient(myAddress)

This registers the address for reward distribution.

---

### Step 3 — Transfer to second account
Tokens transferred to a second address to simulate real user activity.

---

### Step 4 — Distribute reward
Second address called:

distributeReward(amount)

This distributed rewards to the registered recipient.

---

### Step 5 — Claim rewards
Main address called:

claimRewards()

Rewards were successfully claimed.

---

## Result
Completed full reward cycle:

- Token deployed
- Reward opt-in
- Distribution from second account
- Reward claimed successfully

This simulates a real reward workflow between two participants on the Tempo testnet.

## MPP (Machine Payment Protocol)

This token can be used for machine-to-machine payments.

Example:

- A service charges 1 mrUSD per request
- A user sends payment using TIP-20 token
- Rewards are distributed to the service owner

This simulates API monetization using Tempo.
