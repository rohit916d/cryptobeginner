---
title: "Rebase Tokens Explained: Elastic Supply for Beginners"
category: "DeFi"
excerpt: "Rebase tokens change how many coins sit in your wallet — not their price. Learn how elastic supply works and the risks Indian beginners must check first."
read_time: 8
author: Crypto Beginner Editorial Team
cover_image: "/covers/defi.jpg"
created_at: "2026-12-05T05:22:05+00:00"
faqs:
  - question: "Do rebase tokens make you richer when your balance goes up?"
    answer: "Not by themselves. A positive rebase increases the number of tokens you hold, but it also increases the total supply by the same percentage, so your share of the project stays exactly the same. What matters is the price per token after the rebase — if it falls faster than your balance grew, your holding is still worth less in rupees. Always check the rupee value of your holding, not just the token count."
  - question: "Can my token balance go down with a rebase token?"
    answer: "Yes. When the token's market price is below its target, a negative rebase reduces everyone's balance by the same percentage. You lose tokens without selling anything. That is the core risk of elastic supply: your balance is not fixed, and a shrinking balance can combine with a falling price, so the value of your holding can drop on two fronts at once."
  - question: "Are rebase tokens legal in India?"
    answer: "There is no law in India that bans owning rebase tokens specifically, but they are treated like other crypto assets for tax purposes. Any gain on a sale or swap is taxed at a flat 30% with no set-off of losses, and 1% TDS can apply on transfers. The tax rules described here were last checked in December 2026 — verify the latest rules before filing. Buy only through FIU-IND-registered exchanges and keep full records of every rebase event."
---

Imagine opening your wallet one morning and finding that you hold 150 tokens instead of 100 — even though you bought nothing and sold nothing. Your balance changed overnight, on its own. That is the strange idea behind rebase tokens, a type of crypto token whose supply stretches and shrinks automatically. Instead of a fixed number of coins, the token has an elastic supply: the total number of tokens in existence changes on a schedule, and your balance changes with it.

For an Indian beginner, rebase tokens can look confusing — or even magical. Why would a token change how many coins you own? Does a bigger balance mean more money? And what happens when the balance shrinks? This guide explains how rebase tokens work in plain language, why projects build them, and the risks you must understand before touching one.

> **Educational content only.** This is not financial advice. Crypto markets are volatile — never invest money you can't afford to lose. Rebase tokens are an experimental design; this guide explains how they work, not whether you should buy one.

## What Is a Rebase Token?

A rebase token is a cryptocurrency whose total supply is not fixed. Instead, the supply adjusts automatically at regular intervals — often once a day — through an event called a rebase. During a rebase, every holder's balance is multiplied by the same factor. If the supply expands by 10%, your balance grows by 10%. If it contracts by 10%, your balance shrinks by 10%.

The best-known example is Ampleforth (AMPL), an early experiment in elastic supply. Its design target was a price of one US dollar, adjusted over time. Other projects have copied the idea with different targets and schedules, but the core mechanic is the same: the token's supply is a moving number, not a fixed one.

To understand why anyone would build this, remember what a token's supply normally does. Bitcoin has a fixed maximum supply of 21 million coins. Most tokens work the same way: a set number exists, and your balance only changes when you buy, sell, or receive more. A rebase token breaks that rule on purpose. The project is trying to make the price per token stay near a target — usually around one dollar — by changing the supply instead of letting the price swing freely.

Think of it like a pizza that gets cut into more or fewer slices. If the pizza is cut into 8 slices and you own 1, you own one-eighth. If it is re-cut into 16 slices, you now hold 2 slices — but you still own one-eighth of the same pizza. A rebase changes how many slices exist and how many you hold, but your share of the whole stays the same.

## How a Rebase Actually Works

A rebase follows a simple loop with four steps:

1. **A target price is set.** Most rebase tokens aim for a target of one dollar, though some use a different target or one that adjusts slowly over time.
2. **A price feed is checked.** The token's smart contract reads the current market price from an oracle — a service that brings outside data, like prices, onto the blockchain.
3. **The gap is measured.** The contract compares the market price with the target price. If the market price is above the target, the supply is too small for demand. If it is below the target, the supply is too large.
4. **The supply is adjusted.** The contract expands or contracts the total supply, and every holder's balance changes by the same percentage at the same moment.

Here is a worked example. Suppose you hold 100 rebase tokens and the target price is one dollar, but the market price is $1.20 — 20% above target. At the next rebase, the supply expands by 20%. Your balance becomes 120 tokens. Your share of the total supply is unchanged, because every other holder also gained 20%.

Now suppose the price falls to $0.80 — 20% below target. The next rebase contracts the supply by 20%. Your 120 tokens become 96. Again, your share is unchanged; the whole pie simply got smaller.

In theory, expanding supply when the price is high should push the price back down toward the target, and contracting supply when the price is low should push it back up. In practice, it does not always work that way. The market price can stay away from the target for long stretches, and a rebase can make your balance grow while the rupee value of your holding still falls — or shrink while the price falls further.

## Why Would a Project Use Elastic Supply?

Rebase tokens were created to solve a specific problem: the tension between a token's price and its usefulness as a unit of account. A token that swings wildly in price is hard to use for pricing things. If a coffee costs 0.0001 Bitcoin today and 0.0002 tomorrow, merchants cannot rely on it. The rebase idea tries to keep the price per token near a target while letting the supply absorb the volatility instead.

There are three reasons a project might choose this design:

- **A steadier unit of account.** If the price per token stays close to the target, the token becomes easier to use for pricing, lending, or paying. The volatility moves into the balance instead of the price.
- **A different kind of stability experiment.** Stablecoins like USDT and USDC keep their price steady by holding reserves. Rebase tokens try to do it with code alone — no reserves, no custodian, just a supply rule. It is an experiment, and experiments can fail.
- **A supply that responds to demand.** In a normal token, rising demand pushes the price up. In a rebase token, rising demand partly pushes the supply up instead. The project hopes this softens the price swings.

None of this makes a rebase token safe or stable. The design is unusual, few people understand it, and that misunderstanding itself is a risk — many beginners have been surprised to see their balance change and assumed they had been hacked, or assumed a bigger balance meant a bigger profit.

## Rebase Tokens vs Other Token Models

Not all tokens manage supply the same way. Here is how rebase tokens compare with the two most common models:

| Feature | Rebase token | Fixed-supply token | Burn-based token |
|---|---|---|---|
| Total supply | Changes automatically | Fixed at launch | Shrinks over time |
| Your balance | Changes at every rebase | Only changes when you trade | Only changes when you trade |
| Price target | Aims for a set target | No target | No target |
| What absorbs demand | Supply and price | Price only | Price and scarcity |
| Example design | Elastic supply rule | Bitcoin-style cap | Regular token burns |

The key difference is simple: with a fixed-supply or burn-based token, your balance is yours until you move it. With a rebase token, your balance is a moving number that the protocol rewrites on a schedule. That single difference changes how you should think about the holding — you cannot judge it by the token count alone.

## The Risks Beginners Must Understand

Rebase tokens carry risks that ordinary tokens do not. Before considering one, understand each of these:

**Your balance can shrink.** A negative rebase reduces your token count without any action from you. If the price is also falling, the value of your holding can drop twice over — fewer tokens, each worth less. Beginners who only watch their token count can be badly misled.

**The price target is not a guarantee.** Nothing forces the market price back to the target. A rebase token can trade far above or far below its target for weeks. The supply rule is a mechanism, not a promise — and the price can keep moving against you while rebases happen.

**Oracle and smart-contract risk.** A rebase depends on a price feed and a smart contract. If the oracle reports a wrong price, the rebase can be wrong too. If the contract has a bug, balances can be calculated incorrectly. These are technical risks that even experienced users cannot easily check.

**Exchange and wallet confusion.** Some exchanges and wallets do not display rebasing balances correctly. A balance can look frozen, wrong, or missing after a rebase, and withdrawing or depositing around a rebase can create confusion about how many tokens you actually own. Always check a rebase token's balance on a block explorer, not only in an app.

**Thin markets and low liquidity.** Many rebase tokens trade on small decentralised exchanges with thin liquidity, so a modest buy or sell can move the price sharply. That makes the price feed — and the next rebase — harder to predict.

**Scams and copycats.** Because the idea sounds clever, scammers launch fake rebase tokens with names similar to real ones, promising guaranteed returns or a price that "always returns to one dollar". There is no such guarantee. Any project promising a certain return is a red flag.

## How to Check a Rebase Token in 5 Minutes

If you come across a rebase token, run through this quick check before doing anything else:

| Check | What to look for |
|---|---|
| Is it really a rebase token? | Read the project's own documentation. Does it say the supply rebases, and how often? |
| What is the target price? | One dollar? A different target? Does the target change over time? |
| What is the current price vs target? | If the price is far from the target, expect large rebases — in either direction. |
| Where does the price feed come from? | A reputable oracle, or a single small source that could be manipulated? |
| Is the contract audited? | Look for a real audit report from a known firm, not just a badge on a website. |
| Is the token on a real exchange? | Check whether it trades on an FIU-IND-registered Indian exchange or only on small decentralised platforms. |
| Does your wallet handle rebases? | Some wallets show the balance correctly; others do not. Verify on a block explorer. |

If any of these answers are unclear, that is itself an answer: the token is not one you understand well enough to hold. In crypto, "I don't understand it" is a complete reason to stay away.

## Rebase Tokens and Indian Tax

Rebase tokens create a tax headache that ordinary tokens do not. Every rebase changes your balance, and Indian tax rules treat crypto gains at a flat 30% with no set-off of losses — but the rules were written for buying and selling, not for balances that change by themselves. There is no settled public guidance on whether a positive rebase counts as income when it happens, or only when you later sell.

Practically, this means you should keep a record of every rebase event for any token you hold: the date, the number of tokens before and after, and the price at the time. Keep those records alongside your normal buy, sell, and transfer records. If you later sell, the 30% tax and 1% TDS rules apply to the gain in the usual way.

Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing, and consider speaking to a chartered accountant if you hold rebase tokens, because the record-keeping is genuinely more complicated than for ordinary tokens.

## Frequently Asked Questions

### Do rebase tokens make you richer when your balance goes up?

Not by themselves. A positive rebase increases the number of tokens you hold, but it also increases the total supply by the same percentage, so your share of the project stays exactly the same. What matters is the price per token after the rebase — if it falls faster than your balance grew, your holding is still worth less in rupees. Always check the rupee value of your holding, not just the token count.

### Can my token balance go down with a rebase token?

Yes. When the token's market price is below its target, a negative rebase reduces everyone's balance by the same percentage. You lose tokens without selling anything. That is the core risk of elastic supply: your balance is not fixed, and a shrinking balance can combine with a falling price, so the value of your holding can drop on two fronts at once.

### Are rebase tokens legal in India?

There is no law in India that bans owning rebase tokens specifically, but they are treated like other crypto assets for tax purposes. Any gain on a sale or swap is taxed at a flat 30% with no set-off of losses, and 1% TDS can apply on transfers. The tax rules described here were last checked in December 2026 — verify the latest rules before filing. Buy only through FIU-IND-registered exchanges and keep full records of every rebase event.

## The Bottom Line

Rebase tokens are one of crypto's most unusual ideas: instead of letting the price do all the moving, they let the supply — and your balance — move too. The pizza analogy is the one to remember: a rebase cuts the same pizza into more or fewer slices, but your share stays the same. A bigger token count is not a bigger profit, and a shrinking count is a real loss of tokens.

For an Indian beginner, the honest takeaway is this: you do not need to own a rebase token to understand crypto, and most beginners are better off learning the basics first — wallets, exchanges, security, and tax — before touching an experimental design that rewrites your balance on a schedule. If you do explore one, do it with money you can afford to lose, check the target price, the oracle, and the audit first, and keep records of every rebase for your tax filing.

The next step is simple: the next time a token's balance changes on its own, you will know exactly what happened — and whether it helped or hurt you.
