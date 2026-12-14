# Blockchain Fundamentals

Assignment 01 | Solidity 0.8.24 | Foundry

## Objective
Trace a Bitcoin payment through wallet signing, node validation, mining and confirmation; compare Ethereum smart contract execution.

## Project layout
- `src/Assignment.sol` — implementation
- `test/Assignment.t.sol` — local Foundry tests
- `script/Deploy.s.sol` — deployment entry point
- `setup.sh` — pinned library installation
- `.github/workflows/ci.yml` — build/test workflow

## Getting started
Install Foundry from https://getfoundry.sh/introduction/installation/ and Git. From this repository:

```bash
bash setup.sh
forge build
forge test -vvv
```

## Deploy
Start `anvil` in a separate terminal. Import a dedicated test-only signer with `cast wallet import test-deployer --interactive` (never commit keys). Set any variables documented below; use `cp .env.example .env`, edit, then `set -a; source .env; set +a`.

```bash
forge script script/Deploy.s.sol:Deploy --rpc-url http://127.0.0.1:8545 --account test-deployer --sender YOUR_SIGNER_ADDRESS --broadcast
```

Replace the RPC URL with a configured testnet URL for live testing. Fund the signer with test ETH. Do not use mainnet or real funds.

## Demonstration and design notes
**Bitcoin trace:** wallet selects unspent transaction outputs (UTXOs), constructs outputs (recipient and change), signs inputs, broadcasts. Nodes validate signatures/scripts, input availability, amounts and consensus rules, relay valid transactions, and reject double spends. Miners select transactions, construct candidate blocks and perform proof of work. Full nodes validate the winning block; further blocks increase confirmations. A transaction can be valid but unconfirmed. Reorganizations can reverse recent confirmations.

**Ethereum:** externally owned accounts submit signed transactions with nonces and gas fees; validators propose and attest to blocks under proof of stake. EVM execution can modify contract state, emit events or revert. The contract is an Ethereum example, not a Bitcoin simulator. To trace a real payment, use a Bitcoin testnet explorer and record a public transaction ID, inputs, outputs, fee, block height and confirmation count; no real transaction ID is fabricated here.

References: https://bitcoin.org/bitcoin.pdf and https://ethereum.org/en/developers/docs/transactions/.

## Verification status
Educational starter project. Source and tests supplied; not independently compiled or executed in the generation environment. Run the commands above and record actual output before claiming passing tests or deployed addresses. Not audited or production-ready.
