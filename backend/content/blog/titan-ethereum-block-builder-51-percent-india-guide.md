---
noindex: true
title: "Titan Built 51% of Ethereum Blocks: Why It Matters"
category: "Ethereum"
excerpt: "One builder, Titan, built 51% of Ethereum blocks in 30 days and kept 93% of builder profit. What block builders do and why Indian users should care."
read_time: 8
author: Crypto Beginner Editorial Team
cover_image: "/covers/crypto.jpg"
created_at: "2026-12-12T21:45:00+00:00"
faqs:
  - question: "What is an Ethereum block builder?"
    answer: "A block builder is a specialist that assembles an Ethereum block: it chooses which pending transactions go in and in what order, then offers that finished block to the validator whose turn it is to propose. Most validators pick through MEV-Boost, a system where relays pass on the block that pays the validator the most. Titan is one such builder."
  - question: "Does Titan building 51% of blocks mean it controls Ethereum?"
    answer: "No. Building a block is not the same as owning the network or deciding its rules. Validators still propose blocks, other builders still compete, and Titan cannot change balances or rewrite history on its own. The concern researchers raise is narrower: one company deciding transaction order in half of all blocks is a concentration of ordering power."
  - question: "Does this affect an Indian user who simply holds ETH on an exchange?"
    answer: "Not directly in day-to-day use. If you buy or hold ETH through an Indian exchange, your balance and withdrawals work the same way. The story matters as background literacy: it shows how much of Ethereum's inner machinery is run by a small number of specialist firms, which is useful context before using DeFi apps directly."
---

# Titan Built 51% of Ethereum Blocks: Why It Matters

Titan, a specialist firm most crypto users have never heard of, built 51% of all Ethereum blocks over a 30-day period and kept 93% of the profit that block building paid out. That is the headline finding of a study published on 12 December 2026 by Bitquery, a blockchain data company, and reported the same day by CryptoNews, OnchainBeat, Phemex News and other outlets, all carrying the same figures.

This guide explains what an Ethereum block builder actually does, where the money in the study came from, why one firm ended up with almost all of it, and what the concentration does — and does not — mean for a beginner in India. It is an explainer about how Ethereum works under the surface, not a view on any coin's price.

> **Educational content only.** This is not financial advice. Crypto markets are volatile — never invest money you can't afford to lose.

## First, What Is a Block Builder?

Ethereum adds a new block roughly every 12 seconds. Each block is a batch of transactions — transfers, swaps on decentralised exchanges, loan repayments, NFT mints — recorded permanently in a specific order. The participant whose turn it is to add the block is called a validator. Validators lock up ETH as a security deposit, a process called staking, and in return they earn rewards for proposing and confirming blocks.

Here is the part beginners usually miss: most validators do not assemble their own blocks. They outsource that job to a specialist called a block builder. The builder scans the pool of pending transactions, decides which ones to include, arranges them in an order, and produces a finished block. Builders then compete for the validator's slot, usually through a system called MEV-Boost. In that system, builders send their finished blocks to intermediaries called relays, and the relay passes the validator whichever block pays it the most.

Why would anyone pay for the right to assemble a block? Because order is money. If you know a large trade is about to move a price on a decentralised exchange, being placed immediately before or after it can be profitable. If a lending app is about to liquidate a loan — sell a borrower's deposit because its value fell below a safety limit — the first bot to close that loan earns a bonus. The profit available from choosing transaction order is called MEV, short for maximal extractable value.

Automated traders known as searchers or bots therefore pay builders for good positions in a block. Users also add priority fees — tips on top of the basic network fee — to get their transactions included faster. Together, those payments are the prize builders compete for, and they share part of it with validators to win each slot.

## What Bitquery Found in 30 Days

Bitquery studied the period from 11 November to 10 December 2026. According to its figures, bots and users paid builders a total of 30,390 ETH over those 30 days, most of it as direct payments from bots and the rest as priority fees. Builders passed 47% of that total on to validators — the price of winning slots — and kept 7,568 ETH between them, roughly a quarter of the gross amount, before their own running costs.

The striking part is how that kept amount was divided:

| Measure (11 Nov – 10 Dec 2026) | Figure reported by Bitquery |
| --- | --- |
| Share of Ethereum blocks built by Titan | 51% |
| Total ETH kept by all builders | 7,568 ETH |
| ETH kept by Titan | 7,069 ETH (93%) |
| ETH kept by every other builder combined | 499 ETH |
| Most kept by any single rival builder | 304 ETH |
| Share of bot payments to builders received by Titan | 74% |

In other words, Titan built about half the blocks but kept almost all of the profit. Building blocks did not automatically pay, either: the study found BuilderNet built 11% of blocks yet lost 155 ETH net over the period, while Quasar built 17% and kept 141 ETH. The economics rewarded whoever attracted the most valuable bot flow, not simply whoever built the most blocks.

Two independent counts pointed in the same direction, which is why the story travelled. Relayscan data tallied by OnchainBeat showed Titan building 54% of MEV-Boost blocks in the seven days up to 12 December and earning 82% of net profit in that window. CryptoKeyhole, counting from its own Ethereum node, put Titan at 51.1% of all blocks over 30 days. Different methods, similar answer: one builder sits at roughly half the network's block production.

## Three Days Produced Most of the Money

The 30 days were not evenly spread. According to Bitquery, most of the month's builder profit arrived between 3 and 5 December, when prices fell sharply and lending apps liquidated 10,284 loans on Ethereum — about 70% of the month's total. Builders kept 5,062 ETH in those three days, almost all of it Titan's, which is roughly two-thirds of the entire month's builder profit. On the other 27 days, all builders together kept only about 93 ETH a day.

One block shows the mechanism in miniature. On 4 December, a fresh price from Chainlink — a service that feeds market prices to lending apps — pushed a batch of loans on the lending platform Aave past their safety limit. The winning liquidation bot paid Titan 238 ETH to be placed immediately after that price update in the block, and bots in that block paid Titan 348 ETH in total. Titan passed part of the money onward through a shared wallet that collects liquidation bids for Aave and kept about 106 ETH from that single block, according to Bitquery's account.

For a beginner, the lesson is simple: calm markets produce modest ordering profits, while violent price falls produce a rush of liquidations, and the firms positioned to order those transactions collect a large share of the value. December's numbers are therefore partly a crash story, not just a Titan story.

## Why the Biggest Bots All Pay the Same Builder

The study's explanation for Titan's lead is a feedback loop. A bot wants its trades in the next block, so it sends them to the builder most likely to win that block. The builder receiving the most bot trades can assemble the block that pays the validator the most, which makes it win more often, which attracts even more bot flow. Bitquery reported that four of the five biggest bots sent most of their trades to Titan. One large payer, a liquidation bot that borrows through flash loans — loans taken and repaid inside a single transaction — paid builders 3,998 ETH and sent 82% of it to Titan.

Even the bots kept relatively little of what they found. Arbitrage bots, which profit from price gaps between venues, made 3,047 ETH before costs in the period but paid 81% of it to builders for position and kept 263 ETH, about 9%, according to the study. The value in Ethereum's transaction ordering mostly flows upward to whoever controls the ordering — and right now, that is overwhelmingly one firm.

## Does 51% Mean Titan Controls Ethereum?

This is the question that matters, and the honest answer is no — but the concern is real. Building half the blocks is not the same as owning half the staked ETH, deciding Ethereum's rules, or being able to rewrite past blocks. Validators still propose blocks, rival builders still exist, and Titan cannot move your coins or change your balance. A builder's power is about inclusion and order: which transactions get in, and in what sequence.

That narrower power still matters. If one firm orders half of all transactions, it has unusual influence over things like which liquidations happen first and how much value is extracted around large trades. In theory, a dominant builder could also delay or exclude particular transactions, although the study reported no such behaviour, and other builders' blocks would still include them in later slots. Ethereum developers have discussed this concentration risk for years. One proposed fix is inclusion lists: under draft proposal EIP-7805, a committee of validators could require certain transactions to be included in every block, whoever builds it. That proposal is still a draft, not a live rule.

There are also limits to the study itself, and responsible reporting has noted them. It is a single-provider study, and Bitquery sells the data tools it used. The profit figures are before running costs such as servers, staff and deals for trade flow, which the blockchain does not show. Builder names come from tags builders write into their blocks and the addresses they use, so some activity may be missed or mislabelled. Treat the exact percentages as well-supported estimates, not audited accounts.

## What This Means for Indian Users

If you hold ETH through an Indian exchange such as CoinDCX, WazirX or ZebPay, nothing about your account changed because of this study. Your balance, your ability to sell for rupees, and your withdrawal process work exactly as before. Block builders operate deep inside Ethereum's machinery, far below the app screen most users see.

The story is still worth understanding for three practical reasons. First, it corrects a common beginner assumption that a decentralised network means every part of it is evenly spread. Ethereum's validator set is large, yet block assembly has concentrated into very few hands — decentralisation is a spectrum, and different layers concentrate differently. Second, if you ever use DeFi apps directly from your own wallet, transaction ordering affects you personally: it is part of why a swap can execute at a slightly worse price than the one you saw, a cost sometimes described as slippage or MEV. Third, it explains headlines you will keep seeing — about relays, builders, inclusion lists and proposer-builder separation — in the language of one concrete example.

None of this changes India's tax treatment, either. Gains from virtual digital assets are generally taxed at a flat 30% rate in India, and 1% tax deducted at source (TDS) applies on transfers in many situations, whether the asset sat on an exchange or in your own wallet. Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing.

## What to Watch Next

The cleanest test is time. December's figures were inflated by a three-day liquidation wave, so the question is whether Titan's share stays near half in a calmer month. If it does, builder concentration is a lasting feature of how Ethereum blocks are made, and proposals like inclusion lists will get more attention. If the share falls back, December will look like a crash-driven spike. Either way, the numbers to watch are the same ones Bitquery published: share of blocks built, share of bot payments received, and how much builders keep after paying validators.

For beginners, the takeaway is not to trade on this news — it is not that kind of story. It is to understand that behind every Ethereum transaction sits an auction for order, that the auction currently has a dominant winner, and that this is exactly the sort of plumbing detail that separates someone who merely holds crypto from someone who understands the system they are holding it in.

## Keep Learning

- [What Is MEV? Transaction Ordering Explained for India](/blog/what-is-mev-transaction-ordering-india-guide)
- [Ethereum Explained Beyond Cryptocurrency: India Guide](/blog/ethereum-explained-beyond-cryptocurrency-india-guide)
- [What Is Crypto Staking? Earning Rewards Explained](/blog/what-is-crypto-staking-earning-rewards-explained)
