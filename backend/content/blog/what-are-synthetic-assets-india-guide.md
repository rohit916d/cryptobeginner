---
title: "What Are Synthetic Assets? Mirrored Crypto Explained"
category: "DeFi"
excerpt: "Synthetic assets let you track the price of stocks, gold or other cryptos without owning them. Learn how mirrored assets work, their risks, and the India angle."
read_time: 8
author: Crypto Beginner Editorial Team
cover_image: "/covers/defi.jpg"
created_at: "2026-12-02T13:22:22+00:00"
faqs:
  - question: "Do I own the real asset when I buy a synthetic asset?"
    answer: "No. You own a token that mirrors the asset's price, not the asset itself. If you hold a synthetic gold token, you cannot redeem it for physical gold, vote as a shareholder, or claim dividends. Your exposure is to the price movement only, and it depends entirely on the protocol, its collateral and its price feed staying honest."
  - question: "Can Indians use synthetic asset platforms?"
    answer: "Some decentralised platforms are technically reachable from India, but there is no Indian law or regulator that specifically covers synthetic assets. You would be using an unregulated overseas DeFi protocol, usually by connecting a wallet and paying gas fees. Any gains are still taxed at the flat 30% rate with 1% TDS on transfers, so keep full records."
  - question: "What is the biggest risk with synthetic assets?"
    answer: "The price feed, called an oracle. If the oracle reports a wrong price or stops updating, the synthetic token's price can detach from the real asset, and liquidations can trigger incorrectly. Collateral shortfalls and smart-contract bugs are the next biggest risks. Never treat a synthetic token as equal to owning the real asset."
---
# What Are Synthetic Assets? Mirrored Crypto Explained

Imagine you want exposure to the price of gold, or a US tech stock, or even another cryptocurrency — but you do not want to open a brokerage account, buy physical gold, or deal with the paperwork. A synthetic asset is a token that tries to copy, or mirror, the price of something else without you ever owning the real thing. It is a photocopy of a price, not the original.

Synthetic assets live mostly in decentralised finance, or DeFi. They are one of the more clever ideas in crypto, and also one of the easiest to misunderstand. This guide explains what synthetic assets are, how they work, what you can and cannot do with them, and the risks Indian beginners should understand before going anywhere near them.

> **Educational content only.** This is not financial advice. Synthetic assets are complex, experimental financial products — you can lose money even when you understand them, and faster when you do not.

## What Is a Synthetic Asset?

A synthetic asset is a token on a blockchain whose value is designed to track the price of another asset. That other asset can be almost anything with a known price: a cryptocurrency like Bitcoin, a fiat currency like the US dollar, a commodity like gold or oil, a stock index, or even the inverse of an asset's price.

The key word is "track". The token does not contain the underlying asset. It does not hold gold in a vault or shares in a brokerage account. Instead, a smart contract locks up some collateral — usually a cryptocurrency — and mints a new token whose price is pegged to the price of the thing being mirrored. A price feed, called an oracle, tells the contract what the real asset is worth right now, and the system adjusts to keep the token's value close to that price.

Think of it like a train timetable printed on a board. The board is not the train, and it cannot take you anywhere. But if the board is updated correctly, it tells you where the train is. A synthetic asset is the board: useful information about a price, built out of collateral and code rather than ownership.

### A simple example

Suppose a protocol lets you create a synthetic gold token. You lock up cryptocurrency worth, say, ₹1,50,000 as collateral. The protocol mints synthetic gold tokens worth roughly ₹1,00,000 at the current gold price. If gold rises by 10%, your synthetic tokens should be worth roughly ₹1,10,000. If gold falls by 10%, they should be worth roughly ₹90,000. You never touched real gold. You only held a token that mirrors its price.

The word "roughly" matters. Synthetic assets track prices well most of the time, but the tracking is not perfect, and the reasons it breaks are exactly the risks you need to understand.

## How Synthetic Assets Are Created

Most synthetic asset platforms follow the same four-step pattern.

### 1. Collateral is locked up

You deposit cryptocurrency into a smart contract as collateral. Common choices are the platform's own token, Ether, or a stablecoin. The collateral is almost always worth more than the synthetic tokens you receive. This extra margin is called over-collateralisation, and it exists because crypto prices are volatile. If your collateral fell in value, the system needs a buffer so the synthetic token stays backed.

Typical collateral ratios are 150% to 500% or more. That means to mint ₹1,00,000 of synthetic assets, you might need to lock up ₹1,50,000 to ₹5,00,000 of collateral. The exact ratio depends on the protocol and the volatility of the collateral.

### 2. A price feed reports the real price

The smart contract cannot see the outside world. It relies on an oracle — a service that fetches the price of gold, a stock, or a currency from exchanges and data providers and delivers it on-chain. The oracle is the system's eyes. If the oracle is slow, wrong, or manipulated, the synthetic asset's price goes wrong too.

### 3. Synthetic tokens are minted

Once collateral is locked and the price is known, the contract mints the synthetic tokens and sends them to you. These tokens can then be traded on decentralised exchanges, held in a wallet, or used in other DeFi protocols, just like any other token.

### 4. The position is maintained — or liquidated

Your position must stay above the minimum collateral ratio. If the collateral's value falls, or the synthetic asset's price rises, your ratio drops. If it falls below the threshold, the protocol can liquidate part or all of your collateral to protect the system. You can add more collateral or close the position by repaying the synthetic tokens, which are then burned and your collateral is released.

## What Can You Do With Synthetic Assets?

Synthetic assets exist because they offer exposure that is otherwise hard to get. Here are the main uses, explained plainly.

**Price exposure without ownership.** A beginner in India might want to follow the price of an overseas stock or a commodity without opening a foreign brokerage account. A synthetic token offers that exposure from a crypto wallet. It is worth repeating: this is exposure to price movement, not ownership of the asset.

**Access to assets that are hard to buy.** Some assets are restricted, expensive to hold, or simply unavailable through Indian brokers. Synthetic versions can be created for almost anything with a reliable price feed, from stock indices to other cryptocurrencies.

**Hedging.** A trader who holds a cryptocurrency could mint a synthetic token that moves in the opposite direction, partly offsetting losses if the price falls. This is an advanced strategy, and beginners should not attempt it without fully understanding how liquidations work.

**Leveraged exposure.** Some protocols let you mint synthetic assets worth more than your deposit in some configurations, amplifying both gains and losses. This is one of the fastest ways to lose money in DeFi, and it is not a beginner activity.

**Building other DeFi products.** Synthetic tokens can be used as building blocks — deposited into lending protocols, traded against other tokens, or bundled into index-like products. Each layer adds its own risk on top of the synthetic asset's risk.

## Synthetic Assets vs Stablecoins vs Wrapped Tokens

These three ideas sound similar, and beginners often mix them up. Here is how they differ.

| Feature | Synthetic asset | Stablecoin | Wrapped token |
|---|---|---|---|
| What it tracks | Any asset: stocks, gold, crypto, currencies | Usually one fiat currency, typically the US dollar | One specific cryptocurrency, like Bitcoin |
| Backed by | Collateral locked in a smart contract, often over-collateralised | Reserves, or an algorithm, or a mix | The actual asset, held by a custodian or locked in a contract |
| Do you own the underlying? | No — price exposure only | No — you hold a dollar-tracking token | Effectively yes — the wrapped token is redeemable for the real coin |
| Main risk | Oracle failure, collateral shortfall, liquidation | Reserve or depeg risk | Custodian or bridge risk |
| Typical example | A token tracking gold's price | USDT, USDC | Wrapped Bitcoin (WBTC) |

The comparison matters because the risks are different. A wrapped Bitcoin token is backed by real Bitcoin held somewhere. A synthetic gold token is backed by crypto collateral and a price feed. If the price feed breaks, the synthetic token can lose its link to gold entirely, even though nothing happened to gold itself.

## The Risks Beginners Must Understand

Synthetic assets are genuinely innovative, but they stack several risks on top of each other. Understand all of them before considering any interaction.

### Oracle risk

The oracle is the single most important part of the system, and also the most fragile. If an oracle reports a stale price, the synthetic token trades at the wrong value. If an oracle is manipulated — for example, by someone influencing a thinly traded price source — the protocol can mint or liquidate based on a false price. Several DeFi losses over the years have started with an oracle problem. Before using any synthetic asset platform, check which oracle it uses and whether it pulls prices from multiple independent sources.

### Collateral and liquidation risk

Your collateral is a volatile cryptocurrency. If its price falls sharply, your collateral ratio can drop below the minimum in hours, and the protocol may liquidate your position automatically. Liquidations usually include a penalty, so you can lose more than the market move alone would suggest. Monitoring a collateralised position is not a set-and-forget activity.

### Smart-contract risk

The entire system is code. Bugs in that code have cost users real money across DeFi, including in well-known protocols. An audit reduces risk but does not remove it — audits check for known problems, they do not guarantee correctness. If you cannot explain what a protocol's contract does, you should not put money into it.

### No ownership rights

Holding a synthetic stock token gives you no shareholder rights: no vote, no dividend, no claim in a bankruptcy. Holding a synthetic gold token gives you no gold. If the protocol fails, you have no claim on the underlying asset, because the protocol never owned it either.

### Liquidity risk

Some synthetic tokens trade on small pools with thin liquidity. Buying or selling a large amount can move the price against you, a cost called slippage. In a market panic, you may not be able to exit at anywhere near the price the oracle reports.

### Regulatory uncertainty

There is no dedicated Indian law for synthetic assets. They are not shares, not commodities, and not recognised securities in India. Using them means stepping outside every investor-protection framework that exists for traditional markets, and there is no regulator you can complain to if something goes wrong.

## Synthetic Assets in India: What to Know

For an Indian beginner, the practical picture looks like this.

First, synthetic assets are not available on the FIU-IND registered Indian exchanges most beginners use. You would need a self-custody wallet and a decentralised protocol, which means managing your own private keys, paying network gas fees, and taking full responsibility for every click. Fake synthetic-asset sites and Telegram groups promising "mirror" tokens are common — many are simple wallet-drainer scams, so never connect a wallet to a site you have not verified from multiple independent sources.

Second, the tax treatment is the same as for other crypto assets. Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing. Gains from selling or swapping synthetic tokens are taxed at a flat 30%, losses cannot be set off against other income, and 1% TDS applies to transfers above the threshold. Because synthetic positions involve minting, burning and swapping, keeping clean records is even more important than usual — every mint and redemption is a transaction you may need to report.

Third, do not treat a synthetic asset as a substitute for learning the underlying asset. Tracking the price of gold through a synthetic token teaches you nothing about gold, and tracking a stock teaches you nothing about that company. If your goal is to learn about an asset, read about it directly. If your goal is investment exposure, understand that a synthetic token adds protocol risk on top of market risk.

## A 5-Minute Safety Check Before Touching Any Synthetic Asset

1. **Can you explain it?** If you cannot explain collateral, oracles and liquidation in your own words, you are not ready.
2. **Check the oracle.** Does the protocol use a reputable oracle with multiple price sources, or a single feed?
3. **Check the collateral ratio.** What is the minimum ratio, and how close would your position sit to it?
4. **Check the audit.** Has the protocol been audited, when, and were the findings fixed? An audit badge on a website is not proof — read the report.
5. **Check the liquidity.** Is there enough trading volume to enter and exit without heavy slippage?
6. **Use a separate wallet.** Never connect your main wallet, holding your long-term funds, to an experimental protocol.
7. **Start tiny, or not at all.** Most beginners are better off learning the concept and moving on.

## Conclusion

Synthetic assets are one of DeFi's most ambitious ideas: any price in the world, mirrored on a blockchain, accessible from a wallet. They work through collateral, oracles and smart contracts — and each of those three ingredients can fail. They offer price exposure without ownership, which is useful for some and dangerous for many.

For a beginner in India, the sensible approach is to understand the concept, respect the risks, and treat synthetic assets as advanced territory. The learning you take from this guide — how oracles work, why over-collateralisation exists, and what liquidation means — will make you a better reader of every DeFi product you meet later. And if you ever do explore further, do it with a separate wallet, a small amount, and full records for your tax filing.

**Next step:** read our guides on oracles, wrapped tokens and stablecoin depegs to see how the three pieces of the synthetic-asset machine work — and fail — on their own.
