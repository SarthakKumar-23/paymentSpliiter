# [paymentSplitter]

**Description:** Our `paymentSplitter.sol` smart contract first have a address of owner, we decided owner on deployment time. and we have one function `distribuFunds()` which takes a recipients address in form of array with also take their contributions in the form of array
here we put special checks with `if` conditions using our custom error logic and at the end we ran our `for` loop which increment length of recipients addresses by 1, and here we calculate the amount of recipients get according to their shares or contributions

**Features**
- modifiers
- `for` loop
- check with `if` conditions with our custom errors logic because this is more gas efficient than `require()` statements

**Run the Test**
- here you just run `forge test` or `forge test -vvvv` for see more detailed done by foundry

**We Already Done Deployment you check on Ganache for your reference**
Contract Address: 0x5FbDB2315678afecb367f032d93F642f64180aa3

## Foundry

**Foundry is a blazing fast, portable and modular toolkit for Ethereum application development written in Rust.**

Foundry consists of:

- **Forge**: Ethereum testing framework (like Truffle, Hardhat and DappTools).
- **Cast**: Swiss army knife for interacting with EVM smart contracts, sending transactions and getting chain data.
- **Anvil**: Local Ethereum node, akin to Ganache, Hardhat Network.
- **Chisel**: Fast, utilitarian, and verbose solidity REPL.

## Documentation

https://book.getfoundry.sh/

## Usage

### Build

```shell
$ forge build
```

### Test

```shell
$ forge test
```

### Format

```shell
$ forge fmt
```

### Gas Snapshots

```shell
$ forge snapshot
```

### Anvil

```shell
$ anvil
```

### Deploy

```shell
$ forge script script/Counter.s.sol:CounterScript --rpc-url <your_rpc_url> --private-key <your_private_key>
```

### Cast

```shell
$ cast <subcommand>
```

### Help

```shell
$ forge --help
$ anvil --help
$ cast --help
```
