---
date: 2023-12-22
modified: 2024-05-09
description: In-game currencies and selected cryptocurrency transaction-signing schemes, curves, and historical aliases.
tags:
- Tech
- Standards
---

# Currencies

## In-Game Currencies

Examples of purchasable currencies; games can also have earned currencies. Named game editions are retained rather than implying that this is a current, exhaustive catalog.

|               Game                |       Currency       |
|:---------------------------------:|:--------------------:|
|             Fortnite              |        V-Bucks       |
|         League of Legends         |      Riot Points     |
|              Roblox               |        Robux         |
|              EA FC24              |      FC Points       |
|            Candy Crush            |       Gold Bars      |
|          Clash of Clans           |         Gems         |
|             Valorant              |    VALORANT Points   |
|           Rocket League           |       Credits        |
|            Hearthstone            |      Runestones      |
|             Minecraft             |       Minecoins      |
|           Apex Legends            |      Apex Coins      |
|          Genshin Impact           |   Genesis Crystals   |
|       Call of Duty: Warzone       | Call of Duty Points  |
|            Overwatch 2            |    Overwatch Coins   |
|             Destiny 2             |        Silver        |
|             Diablo IV             |       Platinum       |
|       RAID: Shadow Legends        |         Gems         |
|         Battlefield 2042          | Battlefield Currency |
|            The Finals             |      Multibucks      |
|             Fall Guys             |      Show-Bucks      |
|         Forge Of Empires          |      Diamanten       |
|             Hero Wars             |       Emeralds       |
| Game of Thrones: Winter is Coming |    Black Diamonds    |
|              Elvenar              |       Diamonds       |
|        Zoo 2: Animal Park         |       Diamonds       |
|             Farmerama             |    Barnyard Bills    |
|             Hero Zero             |        Donuts        |
|          Goodgame Empire          |         Rubies       |
|             Big Farm              |         Gold         |
|             Seafight              |        Pearls        |

## Cryptocurrency { #crypto-currency }

### Algorithms overview

Selected account/transaction-signing schemes, not a complete list of every cryptographic primitive a network uses. The original catalog includes older networks and token representations; those entries are marked as historical. It is not a guarantee of current wallet or mainnet support.

**Ed25519** is an EdDSA signature scheme over **Edwards25519**, not X25519 key agreement over the Montgomery form of Curve25519. **sr25519** uses Schnorrkel with the Ristretto255 group. Chain-specific variants, hashes, key derivation, and serialization can make otherwise similar-looking schemes incompatible.

An asset does not itself sign a transaction: an account does. Smart-contract accounts can use different authorization rules, and validator/consensus signatures can differ from ordinary user signatures. Bulletproofs and zk-SNARKs are proofs, not signing algorithms.

| Name             | Symbol | Signing scheme / scope                                        | Curve or group                        |
|------------------|--------|---------------------------------------------------------------|---------------------------------------|
| Algorand         | ALGO   | Ed25519                                                       | Edwards25519                          |
| Arweave          | AR     | RSA-PSS, 4096-bit keys (native transactions)                   | Not an elliptic-curve scheme          |
| Avalanche        | AVAX   | ECDSA                                                         | secp256k1                             |
| BNB (formerly Binance Coin) | BNB | ECDSA (ordinary BNB Smart Chain accounts)              | secp256k1                             |
| Bitcoin          | BTC    | ECDSA; BIP340 Schnorr for Taproot                              | secp256k1                             |
| Bitcoin Cash     | BCH    | ECDSA; Bitcoin Cash Schnorr variant                            | secp256k1                             |
| Bitcoin Cash ABC (historical; now eCash) | BCHA (historical; now XEC) | ECDSA example from the original catalog | secp256k1 |
| Bitcoin SV       | BSV    | ECDSA                                                         | secp256k1                             |
| Stacks (formerly Blockstack) | STX | ECDSA                                                    | secp256k1                             |
| Cardano          | ADA    | Ed25519 (payment/stake signing; extended-key derivation is separate) | Edwards25519                     |
| Cosmos           | ATOM   | ECDSA                                                         | secp256k1                             |
| Cronos (formerly Crypto.com Coin) | CRO | ECDSA account example                            | secp256k1                             |
| Dash             | DASH   | ECDSA                                                         | secp256k1                             |
| Decred           | DCR    | ECDSA; Ed25519; Decred-specific Schnorr                        | secp256k1; Edwards25519; secp256k1     |
| DigiByte         | DGB    | ECDSA                                                         | secp256k1                             |
| Dogecoin         | DOGE   | ECDSA                                                         | secp256k1                             |
| EOS (historical catalog entry) | EOS | ECDSA/secp256k1 example; not all supported key types | secp256k1                            |
| MultiversX (formerly Elrond) | EGLD | Ed25519                                                 | Edwards25519                          |
| Energy Web Token | EWT    | ECDSA                                                         | secp256k1                             |
| Ethereum         | ETH    | ECDSA (ordinary externally owned accounts; see validator note) | secp256k1                            |
| Ethereum Classic | ETC    | ECDSA                                                         | secp256k1                             |
| Filecoin         | FIL    | ECDSA (`f1` public-key addresses); BLS (`f3`)                   | secp256k1; BLS12-381                   |
| Hedera           | HBAR   | ECDSA; Ed25519 account keys                                    | secp256k1; Edwards25519                |
| Horizen (legacy chain) | ZEN | ECDSA (historical transparent-spend example)                 | secp256k1                             |
| ICON             | ICX    | ECDSA                                                         | secp256k1                             |
| IOST (original layer 1) | IOST | ECDSA; Ed25519                                              | secp256k1; Edwards25519                |
| Kusama           | KSM    | ECDSA; Ed25519; sr25519                                        | secp256k1; Edwards25519; Ristretto255  |
| Litecoin         | LTC    | ECDSA                                                         | secp256k1                             |
| Monero           | XMR    | CLSAG ring signatures (not ordinary Ed25519; see proof note)    | Edwards25519-based group              |
| NEM (NIS1)       | XEM    | NEM-specific Ed25519 variant; not standard SHA-512 Ed25519       | Edwards25519                          |
| NEO              | NEO    | ECDSA                                                         | NIST P-256                            |
| Nano             | XNO (formerly NANO) | Ed25519 variant using BLAKE2b-512 rather than SHA-512 | Edwards25519                     |
| Near             | NEAR   | ECDSA; Ed25519                                                | secp256k1; Edwards25519                |
| Ontology         | ONT    | ECDSA                                                         | NIST P-256                            |
| Polkadot         | DOT    | ECDSA; Ed25519; sr25519                                        | secp256k1; Edwards25519; Ristretto255  |
| Qtum             | QTUM   | ECDSA                                                         | secp256k1                             |
| Siacoin          | SC     | Ed25519                                                       | Edwards25519                          |
| Solana           | SOL    | Ed25519 transaction signatures                                | Edwards25519                          |
| Stellar          | XLM    | Ed25519 account-signature example                              | Edwards25519                          |
| THORChain        | RUNE   | ECDSA (native Cosmos-style account transactions)                | secp256k1                             |
| Terra            | LUNA / LUNC | ECDSA account example; new Terra and Terra Classic are separate chains | secp256k1                    |
| TerraUSD (Terra Classic) | USTC (formerly UST) | ECDSA account example on Terra Classic          | secp256k1                             |
| Tezos            | XTZ    | `tz1`: Ed25519; `tz2`: ECDSA; `tz3`: ECDSA; `tz4`: BLS          | Edwards25519; secp256k1; NIST P-256; BLS12-381 |
| Theta Network    | THETA  | ECDSA                                                         | secp256k1                             |
| Tron             | TRX    | ECDSA                                                         | secp256k1                             |
| VeChain          | VET    | ECDSA                                                         | secp256k1                             |
| Waves            | WAVES  | Waves Curve25519 signature variant (Ed25519-style signing with X25519 keys) | Curve25519 / Edwards25519 conversion |
| XRP              | XRP    | ECDSA; Ed25519                                                | secp256k1; Edwards25519                |
| Zcash            | ZEC    | Transparent: ECDSA; shielded: pool-specific authorization signatures | Transparent: secp256k1; Sapling: Jubjub; Orchard: Pallas |
| Zilliqa          | ZIL    | EC-Schnorr                                                    | secp256k1                             |

### Scope and protocol notes

- Bitcoin's [BIP340](https://bips.dev/340/) and [Bitcoin Cash's Schnorr signatures](https://documentation.cash/protocol/blockchain/cryptography/signatures.html) are different schemes despite using the same curve.
- [Ethereum validator keys use BLS](https://ethereum.org/en/developers/docs/consensus-mechanisms/pos/keys/), unlike ordinary transaction-signing keys. Similarly, a network's consensus or smart-contract cryptography is not fully described by its account row.
- [Filecoin public-key addresses](https://docs.filecoin.io/core-concepts/filecoin-virtual-machine/addresses.md), [Hedera account keys](https://docs.hedera.com/learn/core-concepts/keys), and [Polkadot account schemes](https://wiki.polkadot.com/learn/learn-cryptography/) distinguish the supported key types. Hedera account signatures are not RSA or NIST P-384.
- [Monero CLSAG](https://www.getmonero.org/resources/moneropedia/clsag.html) is a ring-signature scheme. Bulletproofs/Bulletproofs+ are range proofs and belong in a separate category. In Zcash, zero-knowledge proofs are likewise separate from the signatures authorizing spends; [Orchard](https://zips.z.cash/zip-0224) uses Pallas for application cryptography and Halo 2 for proofs.
- [Nano's signing documentation](https://docs.nano.org/protocol-design/signing-hashing-and-key-derivation/), [NEM's account documentation](https://docs.nem.io/pages/Concepts/address-components/docs.en.html), and [Waves' cryptographic details](https://docs.waves.tech/en/blockchain/waves-protocol/cryptographic-practical-details) describe chain-specific variants. Do not substitute a generic Ed25519 library without checking the exact protocol.
- [Arweave's native transaction format](https://docs.arweave.org/developers/server/http-api) specifies RSA-PSS with 4096-bit keys; this is not a curve name. [MultiversX transaction signing](https://docs.multiversx.com/developers/signing-transactions/) uses Ed25519. [Decred's signature types](https://pkg.go.dev/github.com/decred/dcrd/dcrec) and [Ed25519 implementation](https://pkg.go.dev/github.com/decred/dcrd/dcrec/edwards/v2) include the omitted ECDSA option; the [original IOST implementation](https://github.com/iost-official/go-iost/blob/master/crypto/algorithm.go) supports secp256k1 and Ed25519.
- [Tezos account prefixes](https://octez.tezos.com/docs/active/accounts.html) identify signature schemes. The table covers `tz1`-`tz4`; newer or feature-gated schemes must be checked against the active protocol.
- [eCash replaced the BCHA name and ticker](https://e.cash/blog/bitcoin-abc-rebrands-to-ecash-becomes-the-first-bitcoin-based-network-to-offer-staking) and redenominated units: 1 BCHA = 1,000,000 XEC. [Terra's migration](https://docs.terra.money/migration/exchange-migration/) renamed the original chain's assets LUNC and USTC; the new Terra chain's LUNA is distinct and does not include the original native stablecoins.
- [RUNE is THORChain's native asset](https://docs.thorchain.org/technical-documentation/understanding-thorchain/rune.md). Its historical BEP2 representation is not a signature algorithm; [native account transactions use secp256k1 signing](https://dev.thorchain.org/technical-faq.html#cryptographic-algorithms). Cross-chain vault threshold signatures are a separate mechanism.
