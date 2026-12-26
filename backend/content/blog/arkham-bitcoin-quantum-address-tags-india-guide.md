---
noindex: true
title: "Arkham Tags 1.185 Billion Bitcoin Addresses for Quantum"
category: "Security"
excerpt: "Arkham now labels 1.185 billion Bitcoin addresses by type and flags exposed public keys. What the tag means, what it does not, and the India angle."
read_time: 9
author: Crypto Beginner Editorial Team
cover_image: "/covers/security.jpg"
created_at: "2026-12-12T00:50:00+00:00"
faqs:
  - question: "Does Arkham's tag mean 1.185 billion Bitcoin addresses can be hacked today?"
    answer: "No. The 1,185,754,721 figure is the number of addresses Arkham says it has classified across six script types, not the number with exposed public keys. A separate Public Key Exposed tag marks addresses whose public key is visible on-chain, and even that only matters if a future fault-tolerant quantum computer can run Shor's algorithm at scale. No live quantum exploit against Bitcoin exists today."
  - question: "Which Bitcoin addresses expose their public key?"
    answer: "Early Pay-to-Public-Key (P2PK) outputs put the public key directly in the transaction. Reused Pay-to-Public-Key-Hash (P2PKH) addresses reveal the public key when funds are spent from them. Taproot (P2TR) outputs include a tweaked public key in the output itself. A fresh, never-spent-from hashed address generally shows only a hash of the key."
  - question: "Should Indian users move their Bitcoin because of this?"
    answer: "This article cannot answer that for any individual. The general educational points are to avoid address reuse, be careful with old wallet formats, and never type a seed phrase into a website claiming to check quantum exposure. Moving coins can have fees and Indian tax or reporting implications, so anyone considering it should research carefully and, where needed, consult a qualified professional."
---

# Arkham Tags 1.185 Billion Bitcoin Addresses for Quantum

Arkham's Bitcoin quantum-risk labels, announced on 11 December 2026, have produced a scary-sounding headline: more than 1.185 billion Bitcoin addresses tagged. Read carefully, though, and the story is both less alarming and more useful than the headline suggests. Blockchain analytics firm Arkham Intelligence said its explorer now classifies over 1,185,754,721 Bitcoin addresses across six script types, and applies a separate "Public Key Exposed" tag where an address's public key is already visible on the blockchain. TradingView News, Crypto Briefing and several other outlets reported the same figures on 11 December.

That distinction — classified versus exposed — is the whole point. The 1.185 billion number measures how much of Bitcoin's history Arkham has sorted, not how many keys are exposed, and certainly not how many users are at risk. This guide explains what the labels measure, why an exposed public key matters only in a specific future scenario, and what Indian beginners should and should not do with this information.

> **Educational content only.** This is not financial advice. Crypto markets are volatile — never invest money you can't afford to lose.

## What Arkham Actually Announced

According to the 11 December reporting, Arkham's explorer now sorts Bitcoin addresses into six script types, which are basically the six main "formats" Bitcoin payments have used over the years:

| Script type | Plain-language meaning |
| --- | --- |
| P2PK | Pay-to-Public-Key, the earliest format from 2009–2010 |
| P2PKH | Pay-to-Public-Key-Hash, the classic address starting with 1 |
| P2SH | Pay-to-Script-Hash, addresses starting with 3 |
| P2WPKH | SegWit addresses starting with bc1q |
| P2WSH | SegWit script addresses, also bc1q but longer |
| P2TR | Taproot addresses starting with bc1p |

On top of that classification sits the second, separate label: **Public Key Exposed**. Arkham deliberately kept the two apart because, as the reporting notes, an address's format alone does not settle whether its public key is visible. What matters is the format *and* the address's spending history. Notably, Arkham did not publish a total for how many of the 1.185 billion classified addresses carry the exposed tag — so any headline implying all 1.185 billion are exposed is going beyond what the company said.

## Why an Exposed Public Key Matters at All

To understand the tag, you need one piece of background. Every Bitcoin wallet is built on a pair of keys. The **private key** is the secret that authorises spending; whoever holds it controls the coins. The **public key** is derived from the private key and can be shared. With ordinary computers, working backwards from a public key to the private key is considered practically impossible — that one-way property is a foundation of Bitcoin's security.

The quantum concern is about a specific mathematical tool: **Shor's algorithm**, formulated in 1994. In principle, a sufficiently powerful, fault-tolerant quantum computer running Shor's algorithm could derive a private key from a known public key. Two conditions would both have to hold: the attacker must know the public key, and such a machine must exist and be usable. Arkham's tag addresses only the first condition. As multiple reports on the announcement stressed, an exposed public key is not evidence that anyone has recovered a private key or taken funds, and no live quantum exploit against Bitcoin exists today. Arkham also gave no timeline for when such an attack might become practical.

## The Three Ways a Public Key Becomes Visible

The reporting highlighted three cases, and they are worth understanding because they show why "old" and "new" addresses behave differently.

**Early P2PK outputs.** In Bitcoin's first years, payments were often made directly to a public key, so the key sits in the transaction output for anyone to see, permanently. This is the category behind the most-quoted figure in the quantum debate: Arkham's earlier research attributed roughly 1.1 million BTC to Satoshi-era P2PK addresses with exposed public keys. Those coins are dormant, and what should happen to dormant coins in old formats is an open community debate — the labels now give that debate a public, checkable dataset.

**Reused P2PKH addresses.** A classic address initially reveals only a *hash* of the public key, which is why receiving bitcoin does not by itself expose the key. But when you spend from that address, the transaction must reveal the actual public key so the network can verify your signature. If you then receive more bitcoin at the same address, that new balance sits behind a public key that is already public. This is the technical reason wallet software has advised against address reuse for years — privacy was the usual argument, and quantum exposure is now a second one.

**Taproot (P2TR) outputs.** Taproot, activated in November 2021, includes a tweaked public key directly in the output. That design brought privacy and efficiency benefits, but it means a Taproot output's key material is visible from the moment it is created, without waiting for a spend. This does not make Taproot "broken" — it makes it one of the formats where key visibility is inherent rather than accidental, which is precisely what a labelling system like Arkham's is designed to track.

## The Number Behind the Headline Is Moving

One more data point from the 11 December coverage puts the story in motion rather than frozen in fear. Glassnode data reported by TradingView indicated that quantum-exposed bitcoin fell by about 593,000 BTC in the ten days to 11 December, with the exposed share of supply dropping from roughly 36% to about 33%. In other words, holders — including large ones — have been moving coins out of exposed formats, which is consistent with the large exchange wallet migrations reported earlier this month. Exposure is a measurable, changing quantity, not a fixed verdict on the network.

That context matters for beginners because it reframes the question. The useful question is not "is Bitcoin doomed by quantum computers?" — nobody can answer that today, and anyone claiming certainty either way is selling something. The useful questions are narrower: which formats expose keys, how much bitcoin sits in them, is that amount rising or falling, and what is being built in response. Arkham's labels speak to the first three.

## How to Read Quantum Headlines Without Being Misled

This announcement is a good training example for a skill every crypto beginner needs: separating three different numbers that headlines tend to blur together. The first number is **coverage** — how much data a firm has processed. Here, that is the 1.185 billion classified addresses. The second number is **exposure** — how much actually meets the risk condition. Here, Arkham did not publish that total, so the honest answer is "not disclosed", however unsatisfying that is for a headline writer. The third number is **value at risk** — how much bitcoin sits in the exposed category. That is the figure Glassnode-style tracking estimates, and it is the one reported to have fallen from roughly 36% to about 33% of supply in ten days.

Addresses are also not people. One user can control thousands of addresses, exchanges control addresses holding funds for millions of customers, and the blockchain contains vast numbers of empty, historical addresses that will never be used again. Counting addresses therefore tells you almost nothing about how many individuals could be affected by anything. When a story leads with an address count, ask what fraction holds any bitcoin, and what fraction of *that* is exposed. If the story cannot say, it is reporting a database milestone, not a danger level.

A related habit is checking the verb. "Tagged", "labelled" and "classified" describe bookkeeping. "Exposed" describes a visible public key. "Vulnerable" and "at risk" add a judgement about a future machine. "Hacked" would describe an actual theft, which no source reported here. Much crypto misinformation is just a strong verb attached to a weak fact, and slowing down to notice the verb costs nothing.

## What This Means for Users in India

Most Indian beginners hold bitcoin, if at all, on an Indian exchange such as CoinDCX, WazirX or ZebPay, bought with rupees via UPI or bank transfer. In that setup, you do not control individual addresses — the exchange manages pooled wallets, and its address hygiene is the exchange's responsibility. The practical checks available to you are about the platform: does it publish security practices, has it addressed post-quantum preparation, and can you withdraw to self-custody if you choose to? Those are research questions, not reasons to panic over a headline.

If you hold bitcoin in your own wallet, the general educational hygiene points are boring but real. Avoid reusing addresses; modern wallets generate a fresh address for each receipt by default, so let them. Be aware of very old wallet formats if you have held coins for many years. And treat any website or message offering to "check if your wallet is quantum-safe" in exchange for your seed phrase or private key as a scam — a genuine check needs only a public address, and your seed phrase should never be typed into a website. Quantum headlines are ideal bait for exactly this kind of fraud, because they create urgency around a threat that is not immediate.

Finally, the tax angle that Indian users sometimes forget: moving bitcoin between wallets, or selling it, can have tax and reporting consequences even when the motivation is security. India taxes gains on virtual digital assets at 30%, with 1% TDS on transfers in many situations. Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing. A security-motivated shuffle done without records can create a paperwork problem larger than the theoretical risk it was meant to solve, so keep transaction records whatever you decide.

## Conclusion

Arkham's 11 December announcement classified more than 1.185 billion Bitcoin addresses across six script types and added a separate Public Key Exposed tag for addresses whose public key is visible on-chain — early P2PK outputs, reused P2PKH addresses, and Taproot outputs among them. The 1.185 billion figure is a measure of classification coverage, not of exposed keys or affected users, and an exposed key only becomes a spending risk if a future fault-tolerant quantum computer can run Shor's algorithm at scale, which no report claims exists today. Meanwhile, reported Glassnode data shows exposed bitcoin falling by roughly 593,000 BTC in ten days. For Indian beginners, the takeaways are to read past the headline number, avoid address reuse, never hand a seed phrase to a "quantum checker", and remember that any coin movement carries Indian tax and record-keeping implications.

## Keep Learning

- [Bitcoin Address Types: Legacy, SegWit and Taproot Explained](/blog/bitcoin-address-types-legacy-segwit-taproot-guide)
- [Binance Moves $15 Billion in Bitcoin: The Quantum Wallet Migration Explained](/blog/binance-15-billion-bitcoin-quantum-move-india-guide)
- [83 Crypto Firms and the Post-Quantum Roadmap Pledge Explained](/blog/83-crypto-firms-post-quantum-roadmaps-india-guide)
