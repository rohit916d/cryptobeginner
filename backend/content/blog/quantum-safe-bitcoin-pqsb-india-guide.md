---
noindex: true
title: "Quantum-Safe Bitcoin Transactions (PQSB): India Guide"
category: "Bitcoin"
excerpt: "Seven quantum-resistant Bitcoin transactions landed in blocks mined by four major pools — no protocol change needed. What PQSB is and what it means for Indian holders."
read_time: 11
author: Crypto Beginner Editorial Team
cover_image: "/covers/bitcoin.jpg"
created_at: "2026-12-06T18:50:00+00:00"
faqs:
  - question: "What is PQSB, or Practical Quantum Safe Bitcoin?"
    answer: "PQSB is an experimental way to spend Bitcoin using hash-based signatures that a quantum computer is not expected to break, built to work under Bitcoin's existing rules — no soft fork or protocol change is needed. It was designed by researchers at Yale University, New York University and Espresso Systems, and on 6 December 2026 seven PQSB transactions appeared in blocks mined by four major mining pools. The design comes in two versions: a stronger legacy version that needs a cooperating miner, and a SegWit-compatible version that can travel through Bitcoin's ordinary relay network. The code is experimental and unaudited, so it is a research demonstration, not a finished product."
  - question: "Does PQSB make my Bitcoin quantum-proof today?"
    answer: "No. PQSB protects only coins that are actually spent through its new construction — coins sitting in ordinary addresses gain nothing from it until their owner moves them, and moving them requires using experimental, unaudited software. The researchers themselves warn users not to lock up coins they cannot afford to lose, and the design does not replace a proper post-quantum upgrade to Bitcoin itself, which nine Bitcoin contributors are targeting the end of January 2027 to draft. For an Indian holder, the practical position is unchanged: nothing needs to be done today, and the Indian tax rules are unchanged — crypto gains are taxed at a flat 30% plus a 4% cess, losses cannot be set off, and most transfers attract 1% TDS. Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing."
  - question: "Why does it matter that four mining pools mined these transactions?"
    answer: "Because it shows the design can reach the real network instead of living only in a lab. Foundry USA, F2Pool, AntPool and ViaBTC together mined about 73% of Bitcoin's blocks in the week before the test, so a transaction that lands in blocks from all four is reaching most of the network's block production. Earlier quantum-safe attempts needed a single cooperating miner to carry the transaction by hand — the SegWit version of PQSB travelled through ordinary nodes and the public mempool instead, which is what makes this test different. It is still only seven transactions, and the amounts involved were tiny, but the route into the blocks is the part that matters."
---

# Quantum-Safe Bitcoin Transactions (PQSB): India Guide

On Saturday 6 December 2026, seven unusual transactions appeared on the Bitcoin blockchain. They were not large — the amounts involved were tiny — but they were different from almost every transaction before them: they were built to be safe against a future quantum computer, and they reached the blockchain without any change to Bitcoin's own rules. Four of the world's biggest mining pools put them into blocks, and the experiment behind them, called Practical Quantum Safe Bitcoin (PQSB), was published only the day before. This guide explains what actually happened, how the design works in plain language, why the mining pools matter, what it does not do, and what — if anything — it means for an Indian holder.

> **Educational content only.** This is not financial advice. Crypto markets are volatile — never invest money you can't afford to lose. This guide explains a research experiment reported on 5–6 December 2026; it does not recommend buying, selling or holding any asset, and it does not predict where prices will go.

## What Happened: Seven Transactions, Four Pools, No Protocol Change

The story starts with a research paper. On 5 December 2026, researchers from Yale University, New York University and Espresso Systems published a paper titled "Practical Quantum Safe Bitcoin", presenting what they described as the first truly practical quantum-safe transaction construction that requires no modifications to the Bitcoin protocol. The authors are Yale computer science professor Ben Fisch, who is also chief executive of Espresso Systems, New York University's Benedikt Bünz, and Espresso researcher "gets". The same day, they began testing the design on Bitcoin's live network.

The next day, 6 December, the test produced its clearest result. According to a snapshot of the PQSB Explorer shared by Solid Intel and reported by crypto.news, CryptoCompass, KuCoin, TokenPost and Live Bitcoin News, seven transactions using the PQSB construction appeared in Bitcoin blocks 978,971 through 978,983. The pools that mined them are the four largest in the network:

| Pool | Block | PQSB transactions |
|---|---|---|
| Foundry USA | 978,971 | 2 |
| F2Pool | 978,975 | 1 |
| AntPool | 978,976 | 1 |
| ViaBTC | 978,979 | 1 |
| Later blocks in the range | up to 978,983 | 2 |

The same day brought a second, larger data point. F2Pool's block 978,988, mined at 08:03:37 UTC on 6 December, contained 19 transactions spending experimental PQSB outputs and 91 transactions funding them — 110 tagged transactions out of 2,323 in the block, according to Espresso's explorer as reported by asic.tools. The two sets of numbers describe different stages of the same experiment: funding transactions lock coins into the new format, and spending transactions move them out again.

To put the pools' role in perspective, Foundry USA, AntPool, F2Pool and ViaBTC together found about 73% of Bitcoin's blocks in the week before the test, according to mempool.space pool rankings — Foundry USA 26.6%, AntPool 22.4%, F2Pool 16.1% and ViaBTC 8.0%. A transaction that lands in blocks from all four is reaching most of the network's block production, not a single friendly operator.

## The Week That Made This Test Matter

PQSB did not appear in a vacuum. It arrived at the end of the most anxious week Bitcoin has had in years, and the timing explains why a seven-transaction experiment made headlines around the world.

On 2 December, the US National Security Agency, the Cybersecurity and Infrastructure Security Agency and the Office of the National Cyber Director issued a joint statement confirming that findings recently disclosed by frontier AI companies affect the security of some existing cryptographic systems, and urging owners of national-security systems to accelerate the move to post-quantum cryptography. The agencies stressed that the discoveries pose no immediate, widespread threat for now.

On 5 December, OpenAI and Anthropic published a joint statement saying their own unreleased AI models had independently found previously unknown weaknesses in the mathematics behind the cryptography that protects the internet, while also saying those weaknesses "aren't an immediate threat to the public". Both companies said they have moved up the migration of their own systems to post-quantum cryptography, targeting the first half of 2027.

The market reaction was severe. Bitcoin fell from around $60,000 on 2 December to below $50,000 on 4 December and as low as about $41,000–$43,000 on 5–6 December, its lowest since early 2024, before steadying near $43,900 on Sunday 6 December. The Crypto Fear & Greed Index printed readings of 2 to 8 out of 100 — extreme fear — during the same stretch. More than 1,200 long-dormant wallets moved about $1.2 billion of Bitcoin into newer address types over the same days, in what analysts described as a precautionary move by early holders.

That is the backdrop against which PQSB landed. The week's other responses were institutional: Binance announced a $10 million Post-Quantum Support Program and began moving its cold-wallet funds to fresh addresses, River moved 32,231 BTC into a new custody system, and nine Bitcoin contributors set a target of the end of January 2027 to draft post-quantum upgrade proposals. PQSB is the research side of the same story — a working demonstration that quantum-resistant spending is possible on today's Bitcoin, rather than a promise about a future upgrade.

## How PQSB Works, in Plain Language

Bitcoin's security rests on digital signatures. When you spend Bitcoin, you sign the transaction with your private key, and the network checks that signature against your public key. Today's signatures use a type of mathematics — elliptic curves — that ordinary computers cannot reverse, but that a sufficiently powerful quantum computer could, in theory, break. That is the whole of the quantum threat in one sentence: a future machine could work backwards from a visible public key to the private key behind it.

PQSB replaces that signature with a different kind of mathematics: hash-based signatures. A hash function scrambles data into a fixed-length fingerprint, and — unlike the elliptic-curve mathematics Bitcoin uses today — hash functions are not known to be breakable by quantum computers. The researchers' idea is to build a Bitcoin transaction whose spending conditions are written in hash-based terms, using only the transaction rules Bitcoin already has. Because the construction fits inside existing rules, it needs no soft fork — no network-wide upgrade, no vote, no change to the protocol.

The paper presents two versions of the design, and the difference between them is the difference between strength and convenience:

| Version | Security | How it reaches a block |
|---|---|---|
| PQSB-legacy | Around 124 bits of classical forgery security | Non-standard transaction — must be sent directly to a cooperating miner |
| PQSB-segwit | Lower security margin (one test targeted about 88 bits) | SegWit-compatible — can be broadcast through Bitcoin's ordinary relay network |

The legacy version is the stronger of the two, but its funding output is large enough that ordinary Bitcoin nodes refuse to forward it. That is why the team's first legacy test had to be delivered straight to MARA Pool, which mined the spend in block 978,560. The SegWit version wraps its script in a standard pay-to-witness-script-hash output — the output type many multisig wallets already use — so ordinary nodes pass it along like any other transaction. That is the version that matters for the 6 December test: if the seven transactions used the SegWit design, they took the ordinary path into blocks from pools producing nearly three-quarters of Bitcoin's output, with no special arrangement at all.

There is a cost, and it is size. A PQSB spend needs roughly eight times more block space than an ordinary transaction, because hash-based signatures are much larger than the elliptic-curve signatures Bitcoin normally uses. Signing is also slower: the legacy construction took an average of 17.1 seconds on a laptop in the team's measurements, and under 20 seconds on an average Apple M3 laptop, or a little over 2 seconds on a high-end NVIDIA RTX 5090 graphics card. Those numbers are acceptable for a rare, high-value move — they are not what you would want for everyday payments.

## The Experiments That Led Here

The seven transactions on 6 December were not the first PQSB spends. The research team had been testing the design on the live network for days, in small steps, and the earlier experiments explain how the pieces fit together.

The first public sighting came on 4 December, when mempool.space developer Mononaut flagged an unusual quantum-resistant transaction on the network. Espresso confirmed the same day that the transaction was part of its PQSB research. The team's public log shows the sequence: researchers locked 31,559 satoshis — a tiny fraction of one Bitcoin — into the new format in block 978,454, then spent the funds two blocks later through a transaction mined by Luxor. The spend cost a network fee of 3,400 satoshis, worth around $2 at the time, leaving 28,159 satoshis transferred to the destination address.

A second experiment followed in block 978,542, mined by F2Pool, targeting about 88.09 bits of classical forgery resistance. A legacy-version pair was then sent directly to MARA Pool, which mined the spend in block 978,560. The 6 December batch — seven spends across four pools, plus the 19 spends and 91 funding transactions in F2Pool's block 978,988 — extends the same pattern from single-pool tests to the network's biggest block producers.

It is worth comparing PQSB with the earlier attempt it is most often measured against. In August 2026, StarkWare demonstrated its own quantum-safe Bitcoin transaction, but that transaction needed MARA Pool's Slipstream service — a private channel for submitting transactions directly to a miner — to reach a block. PQSB's SegWit version is designed to avoid exactly that: if it works as described, the transaction travels through the public mempool like any other, and any pool can include it. The 6 December test is evidence that the design can do that in practice, at least for a handful of transactions.

## What PQSB Does Not Do

A week of fear produces confident claims in both directions, and this experiment is easy to overstate. Four limits matter, and the researchers themselves state the most important ones.

First, PQSB protects only coins that are actually spent through it. Coins sitting in ordinary addresses gain nothing from the experiment until their owner moves them using the new construction — and moving them means using experimental, unaudited software. As CryptoCompass put it in its report on the test, existing coins gain nothing until moved. The seven transactions on 6 December were research spends of small amounts, not a migration of anyone's savings.

Second, the implementation is experimental and unaudited. The public code repository labels the software experimental, and it warns users not to lock up coins they cannot afford to lose. The construction has not been through independent security review, and the researchers are explicit that it cannot replace a clean post-quantum soft fork — a proper protocol-level upgrade, with new signature schemes built into Bitcoin itself. That longer work is only now being drafted, with nine Bitcoin contributors targeting the end of January 2027 for their proposals.

Third, the design is a fallback, not a finish line. Its own authors describe it as a deployable, soft-fork-free fallback solution — something Bitcoin could use if the quantum threat arrived before a proper upgrade was ready. The SegWit version trades away some security margin to fit through the ordinary relay network, and the legacy version trades away convenience to keep its full strength. Neither version is the final answer, and neither is meant to be.

Fourth, none of this changes the timeline of the threat. No quantum computer that can break Bitcoin's signatures has been demonstrated, and the agencies and companies at the centre of this week's warnings all said the same thing in different words: the findings pose no immediate, widespread threat for now. PQSB is preparation for a long-term risk, demonstrated during a week of panic — not evidence that an attack is happening, or that one is imminent.

## What It Means for Indian Users

For an Indian holder, the short answer is: nothing needs to be done today, and nothing about this experiment changes the rules you already live under.

If you hold Bitcoin on an Indian exchange such as CoinDCX, WazirX or ZebPay, your coins are held by the exchange, and the exchange decides how its wallets are secured. If you hold Bitcoin in your own wallet, the coins are almost certainly in a modern address format that hides your public key until you spend — the old pay-to-public-key format that exposes it belongs mainly to very early wallets. Either way, PQSB is not something you can or should use today: it is research code, unaudited, with an explicit warning against locking up coins you cannot afford to lose.

The longer answer has three parts that matter more than the experiment itself.

First, expect the quantum story to keep producing alarming headlines. This week alone has brought a US government warning, a $10 million Binance program, a $1.4 billion custody migration, more than $1 billion of dormant coins moving, and now a working quantum-safe transaction design. Each of those is a real event, and each is also a hook for the next round of rumours. The useful habit is the same one that applies to every crypto headline: check whether the story names a verifiable source — a published paper, a block number, a named company announcement — and be sceptical of anything that does not.

Second, expect scams riding on the story. Binance warned this week that it will never ask users to send funds, share a recovery phrase or provide a private key for any reason, and the same warning applies to every exchange and wallet provider. Any message — on Telegram, WhatsApp, X or email — that tells you to urgently move your coins to a "safe" address, connect your wallet to a migration site, or share your seed phrase to protect your funds from a quantum attack is a scam. No genuine security upgrade has ever required a customer to do any of those things, and no genuine upgrade needs you to act in the next few minutes. In India, you can report crypto fraud to the National Cyber Crime Reporting Portal at cybercrime.gov.in or by calling 1930.

Third, the Indian rules are unchanged. Crypto gains in India are still taxed at a flat 30% plus a 4% cess, losses cannot be set off against other income, and most transfers still attract 1% TDS under Section 194S. A research experiment on the Bitcoin network does not change a single Indian rule, and it does not change the tax treatment of anything you hold. Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing.

## Why Seven Small Transactions Matter

It would be easy to dismiss seven transactions carrying tiny amounts as a curiosity. The reason the test drew coverage from crypto.news, KuCoin, TokenPost, Live Bitcoin News and others on the same day is not the money involved — it is what the test proves about the route.

Before PQSB, a quantum-safe Bitcoin spend needed either a protocol change that does not yet exist, or a private arrangement with a single miner. The 6 December test shows a third possibility: a spend that fits inside today's rules, travels through the ordinary network, and lands in blocks mined by four pools that together produce about three-quarters of Bitcoin's blocks. That is a meaningful engineering result, even at the scale of seven transactions, because it turns a theoretical fallback into something that has actually run on the live network.

It is also a useful corrective to the week's panic. The sell-off that took Bitcoin from around $60,000 to below $42,000 was driven by fear that the cryptography underneath it might be weaker than believed. PQSB does not prove the fear wrong — the threat it addresses is real enough that the NSA, OpenAI, Anthropic, Binance, River and nine Bitcoin developers are all working on it. But it does show that the industry's response is not only warnings and funding announcements. Somewhere in the middle of the worst week in years, researchers put a working answer on the chain itself, in blocks anyone can verify, using rules that already exist.

That is the right way to read this story: not as a reason to buy or sell anything, and not as proof that Bitcoin is now quantum-proof — it is not — but as evidence that the tools for the long transition are being built in public, one small transaction at a time.

## Frequently Asked Questions

### What is PQSB, or Practical Quantum Safe Bitcoin?

It is an experimental way to spend Bitcoin using hash-based signatures that a quantum computer is not expected to break, built to work under Bitcoin's existing rules — no soft fork or protocol change is needed. It was designed by researchers at Yale University, New York University and Espresso Systems, and on 6 December 2026 seven PQSB transactions appeared in blocks mined by four major mining pools. The design comes in two versions: a stronger legacy version that needs a cooperating miner, and a SegWit-compatible version that can travel through Bitcoin's ordinary relay network. The code is experimental and unaudited, so it is a research demonstration, not a finished product.

### Does PQSB make my Bitcoin quantum-proof today?

No. PQSB protects only coins that are actually spent through its new construction — coins sitting in ordinary addresses gain nothing from it until their owner moves them, and moving them requires using experimental, unaudited software. The researchers themselves warn users not to lock up coins they cannot afford to lose, and the design does not replace a proper post-quantum upgrade to Bitcoin itself, which nine Bitcoin contributors are targeting the end of January 2027 to draft. For an Indian holder, the practical position is unchanged: nothing needs to be done today, and the Indian tax rules are unchanged — crypto gains are taxed at a flat 30% plus a 4% cess, losses cannot be set off, and most transfers attract 1% TDS. Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing.

### Why does it matter that four mining pools mined these transactions?

Because it shows the design can reach the real network instead of living only in a lab. Foundry USA, F2Pool, AntPool and ViaBTC together mined about 73% of Bitcoin's blocks in the week before the test, so a transaction that lands in blocks from all four is reaching most of the network's block production. Earlier quantum-safe attempts needed a single cooperating miner to carry the transaction by hand — the SegWit version of PQSB travelled through ordinary nodes and the public mempool instead, which is what makes this test different. It is still only seven transactions, and the amounts involved were tiny, but the route into the blocks is the part that matters.

## Keep Learning

- [Post-Quantum Crypto Alert: What Indian Users Must Know](/blog/post-quantum-crypto-warning-india-guide)
- [Bitcoin Core Developers Prioritise Post-Quantum Signatures](/blog/bitcoin-developers-post-quantum-signatures-india-guide)
- [Binance Pledges $10M for Post-Quantum Security: India Guide](/blog/binance-10-million-post-quantum-security-india-guide)
