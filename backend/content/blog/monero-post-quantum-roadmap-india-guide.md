---
noindex: true
title: "Monero's Post-Quantum Roadmap: 3 Stages, No Dates Yet"
category: "Security"
excerpt: "Monero has published a three-stage plan to go fully post-quantum — FCMP++, Jamtis and a turnstile migration. No dates yet. What it means for Indian users."
read_time: 11
author: Crypto Beginner Editorial Team
cover_image: "/covers/security.jpg"
created_at: "2026-12-07T04:20:00+00:00"
faqs:
  - question: "What is Monero's post-quantum roadmap?"
    answer: "It is a three-stage plan published on 5 December 2026 by Monero contributor tevador, and announced the same day by Monero's official X account as a top priority with an accelerated timeline. Stage one implements FCMP++ and Carrot, which are classical privacy upgrades. Stage two, 'some time later', adds Jamtis addresses with post-quantum privacy. Stage three, also 'some time later', moves Monero to a fully post-quantum protocol, migrating old coins through a 'post-quantum turnstile'. None of the three stages has a date, a budget or a named owner — it is a research issue, not deployed code."
  - question: "Is Monero quantum-safe today?"
    answer: "No. Monero's current signatures and privacy protections are classical cryptography, and the roadmap's first stage does not change the signature mathematics at all — it improves privacy and key handling using the same kind of cryptography Monero already uses. The post-quantum protections only begin at stage two, and the full protocol is stage three, with no schedule published. For an Indian user, nothing needs to be done today: there is no upgrade to install and no migration to join, and any message telling you to urgently move your XMR to a 'safe' address is a scam. Indian tax rules are unchanged — crypto gains are taxed at a flat 30% plus a 4% cess, losses cannot be set off, and most transfers attract 1% TDS. Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing."
  - question: "Why is the quantum problem harder for a privacy coin like Monero?"
    answer: "Because Monero's privacy is retroactive. Bitcoin's risk is mostly about coins whose public keys are visible: a future quantum computer could work backwards to the private key and spend them. Monero hides the sender, the receiver and the amount in every transaction, so a quantum computer that breaks its cryptography could do more than steal coins — it could unmask years of past transactions that were supposed to stay private forever. That is why the roadmap needs a migration design, the 'post-quantum turnstile', that lets a holder prove ownership of an old output and mint a replacement under the new rules, rather than simply swapping in a new signature scheme."
---

# Monero's Post-Quantum Roadmap: 3 Stages, No Dates Yet

The Monero post-quantum roadmap is here — or at least, the plan for it is. On 5 December 2026, Monero contributor tevador published a research issue sketching a three-stage route to a fully post-quantum Monero, and the project's official X account announced it the same evening, calling a fully post-quantum Monero "a top priority" with "an accelerated timeline". Within a day, Monero's price had jumped about 20% from its Saturday low, at a moment when the rest of the crypto market was still reeling from its worst week in years. This guide explains what the roadmap actually says, why a privacy coin faces a harder quantum problem than Bitcoin, what each of the three stages does, what the plan still lacks — dates, owners and a budget — and what, if anything, it means for Indian users.

> **Educational content only.** This is not financial advice. Crypto markets are volatile — never invest money you can't afford to lose. This guide explains a published research proposal reported on 5–7 December 2026; it does not recommend buying, selling or holding any asset, and it is not legal advice.

## What Happened on 5 December

The facts, as reported on 5–7 December 2026 by CryptoNews, TokenPost, FXStreet, U.Today, Pluang and Cryptovka, are:

- **A research issue was opened on 5 December 2026.** Monero contributor tevador published a GitHub research issue titled around a fully post-quantum Monero, setting out the current plan in three steps. The issue is the step before a formal improvement proposal — a design document for discussion, not code.
- **The official account announced it the same day.** Monero's official X account posted: "We're excited to announce the fully post-quantum Monero roadmap! Fully post-quantum Monero is a top priority, with emphasis on an accelerated timeline!" The post quoted tevador's proposal.
- **The timing is explicitly about "recent events".** Tevador wrote in the issue: "Given recent events, we need to accelerate research for a fully post-quantum solution for Monero." He did not name the events, but the context is hard to miss: on 2 December, the US National Security Agency, CISA and the Office of the National Cyber Director issued a joint statement confirming that findings disclosed by frontier AI companies affect the security of some existing cryptographic systems; on 5 December, OpenAI and Anthropic published a joint statement saying their own unreleased AI models had found previously unknown mathematical weaknesses in the cryptography that protects the internet.
- **The market reacted fast.** Monero fell as low as $238.23 on Saturday 6 December, then rose 19.8% in the 24 hours to 23:00 UTC on Sunday to $291.21, according to CoinGecko, and was holding above $300 on Monday morning, according to FXStreet. At roughly ₹92.92 to the dollar, that is about ₹27,100 at $291 and about ₹27,900 at $300 — approximate figures, since the rupee price moves with both XMR and the exchange rate.
- **The rebound came after a steep fall.** Monero had fallen about 26% over the previous week and about 46% over the previous month, and in early November it traded above $640. The weekend bounce recovered only part of that decline, and it followed a week in which Bitcoin fell to $40,952.89 over the weekend — its lowest since January 2024 — before rebounding about 6% to roughly $46,272 on Monday.

Two things are worth holding apart from the start. The roadmap is a genuine, detailed technical proposal from a long-standing Monero researcher. It is also, by its own author's admission, undated, unfunded and unstaffed. Both facts matter, and this guide treats them together.

## Why Monero's Quantum Problem Is Different

To understand why Monero needs a three-stage plan when Bitcoin's answer looks simpler, it helps to see what each network is actually protecting.

Bitcoin's quantum risk is, in the main, a spending risk. Bitcoin transactions are signed with elliptic-curve signatures. A sufficiently powerful quantum computer could, in theory, work backwards from a visible public key to the private key behind it and spend the coins. Coins in modern address types hide their public key until they are spent, so the exposed set is mostly very old coins — which is why more than 1,200 long-dormant wallets moved about $1.2 billion of Bitcoin into newer address types during the same anxious week. The threat is real, but it is about future theft of specific coins.

Monero's risk is wider, because Monero is a privacy coin. Every Monero transaction hides three things that Bitcoin shows openly: who sent it, who received it, and how much moved. It does this with ring signatures, which mix the real sender in with decoys; stealth addresses, which give each payment a one-time address; and confidential amounts, which hide the value. If a future quantum computer breaks the cryptography underneath those tools, the damage is not only that coins could be forged or stolen. It is that years of past transactions — transactions that were supposed to stay private forever — could be unmasked after the fact. Privacy, unlike a balance, cannot be re-secured once it has been revealed.

That is the core reason the roadmap is a migration plan, not just a signature swap. A new signature scheme protects future transactions. It does nothing for coins already sitting in old outputs, which is why the third stage needs a "post-quantum turnstile": a way for a holder to prove ownership of an old output and mint a replacement under the new rules, without revealing the link between the old and the new. The turnstile is a research design published separately by Monero developer jeffro256. It is not deployed code, and the roadmap attaches no schedule to building it.

There is a second difference. Bitcoin's post-quantum work already has a live demonstration: on 6 December, seven quantum-safe Bitcoin transactions using hash-based signatures landed in blocks mined by four major pools, in an experiment called PQSB. Monero has no equivalent demonstration. Its roadmap starts with classical upgrades that do not resist a quantum computer at all, and the quantum parts are still on paper.

## The Three Stages, in Plain Language

The research issue sets out the plan in three steps. Two of them are explicitly labelled "some time later" — the author's own phrase, not a paraphrase.

| Stage | What happens | Quantum-resistant? | When? |
|---|---|---|---|
| 1. FCMP++ and Carrot | Full-chain membership proofs replace ring signatures; Carrot upgrades wallet key handling | No — "fully classical protocols" | First |
| 2. Jamtis | New address format compatible with FCMP++, with post-quantum privacy | Partly — privacy, not full soundness | "Some time later" |
| 3. Fully post-quantum protocol | New protocol with post-quantum privacy and soundness, plus a turnstile migration | Yes, as designed | "Some time later" |

### Stage 1: FCMP++ and Carrot — better privacy, same maths

The first stage implements two long-running Monero upgrades. FCMP++ — full-chain membership proofs — would replace the ring-signature anonymity Monero uses today with a system that proves a spend belongs to the full set of outputs on the chain, rather than to a small ring of decoys. Carrot is the companion upgrade for wallet activities, improving how wallets handle keys.

The issue calls both of them "fully classical protocols", and that is deliberate. They improve privacy and forward secrecy — the property that a leaked key should not expose past transactions — without changing the signature mathematics. A quantum computer would break them just as it would break today's Monero. Their value is as groundwork: Jamtis is designed to be compatible with FCMP++, so stage one builds the foundation stage two stands on.

### Stage 2: Jamtis — post-quantum privacy arrives

The second stage is where post-quantum protection first appears, and it starts with the address. Jamtis is an addressing protocol built to work with FCMP++ that protects the recipient against a quantum attacker. Under the sketch, a Monero address would have four fields: a spend key, a classical encryption key, a post-quantum key, and an encrypted payment ID.

The practical consequence is visible in the size. An address under this design would be 183 bytes, which encodes to roughly 250–300 characters — noticeably longer than the 95-character addresses Monero users are used to. That is a small preview of the trade-offs that run through the whole plan: post-quantum safety costs space, and Monero's design accepts that cost.

### Stage 3: A fully post-quantum protocol — and the turnstile

The third stage is the destination: a complete protocol with post-quantum privacy and soundness, meaning both that transactions stay private and that nobody can forge a spend. Because existing outputs sit under the current signature scheme, the plan needs a migration path, and the answer is the post-quantum turnstile. A holder would prove ownership of an old note and mint a replacement under the new rules — moving the value across the cryptographic boundary without creating a public link between the old and new coins.

The turnstile is the least developed part of the plan. It is a published research design, not a specification and not code, and the issue gives no date for building it. That matters because the turnstile is also the part that protects existing holders: without it, a post-quantum Monero would secure new coins while leaving old ones exposed.

## What the First Design Looks Like

The issue also sketches an initial design for the final protocol, and the ingredients tell you how the Monero research community thinks about the problem:

- **FRI-based zk-STARKs** for the zero-knowledge proofs — proofs that a transaction is valid without revealing its contents, built without a trusted setup ceremony.
- **SPHINCS+ signatures** to authorise spending — a hash-based signature scheme that is already standardised and is not known to be breakable by quantum computers.
- **Classical X448 key exchange together with MIKE**, a post-quantum key-exchange scheme — a hybrid approach, so the design does not depend on a single new algorithm.
- **A Poseidon hash function with a 248-bit output** as the protocol's hash.
- **Support for multisignatures, presigned transactions and hardware wallets**, and a design that conceals transaction amounts.

The issue lists ten properties it wants and four costs it accepts. The costs are concrete, and they are the honest part of the document:

- **Transaction sizes grow sharply.** A transaction proof takes "a couple hundred KB", and transaction sizes on the peer-to-peer layer would reach "hundreds of KB" — against a few kilobytes today. That means more bandwidth, more storage and slower syncing for every node on the network.
- **Wallet scanning gets more expensive.** Scanning the chain would cost about 5 milliseconds per on-chain transaction, which adds up across a chain with millions of transactions.
- **Unlinkable subaddresses disappear.** Under the design, "unlinkable subaddresses are not possible; addresses include an encrypted payment ID instead." Users who rely on subaddresses for separating identities would lose that tool.
- **No lattices.** The design deliberately avoids lattice-based cryptography, which is the approach most post-quantum standards use, on the grounds that the hash- and STARK-based route fits Monero's needs better.

None of this is a criticism of the plan — it is the plan's own accounting, and it is more detailed than most roadmap announcements manage. But it is also why the document reads as a research starting point rather than a product announcement. A design that multiplies transaction sizes a hundredfold and drops a feature users rely on needs years of engineering before it can ship, and the issue does not pretend otherwise.

## The Market Reaction, Kept in Proportion

The price move is easy to report and easy to misread, so it is worth stating plainly. Monero rose about 20% in a day on the back of the roadmap announcement, at a moment when the whole market was bouncing from a brutal weekend. Bitcoin itself rebounded about 6% on Monday from its lowest level since January 2024. A rising price after a roadmap announcement is a market reaction to news, not a verdict on the technology — and it is certainly not a reason to buy, sell or hold anything. This guide does not predict where the price will go, and a roadmap with no dates is not a product launch.

There is also context the headlines skipped. In the days before the announcement, Monero fell about 5% on a day when rumours circulated that its privacy had been cracked. As of December 2026, no government, company or research group has published evidence that Monero's core privacy protocol was broken, and the roadmap itself is about a future threat, not a present breach. Rumours without evidence are a recurring feature of this market, and the useful habit is the same one that applies to every crypto headline: check whether the story names a verifiable source — a published paper, a named announcement, a block number — and be sceptical of anything that does not.

The other piece of context is access. Monero has been steadily losing exchange listings: KuCoin, for example, delisted Monero, with users able to withdraw their XMR only until 31 December 2026 at 8:00 UTC. For an Indian user, that means Monero is far harder to buy, sell or move through a mainstream exchange than Bitcoin or Ethereum, and the roadmap does nothing to change that. A technical plan for the network's future does not restore listings, and it does not make an exchange accept a coin it has decided to drop.

## What It Means for Indian Users

For most Indian crypto users, the honest answer is: very little, right now. There is no upgrade to install, no migration to join, and no deadline to meet. The roadmap is a research issue, and the stages that would actually protect coins have no dates at all. If you hold Monero, the practical position is unchanged from last week — and the same basic safety habits still apply.

**Do not act on "quantum upgrade" messages.** The week's quantum panic has already produced scams, and Binance warned this week that it will never ask users to send funds, share a recovery phrase or provide a private key for any reason. The same warning applies to every exchange and wallet provider. Any message — on Telegram, WhatsApp, X or email — that tells you to urgently move your coins to a "safe" address, connect your wallet to a migration site, or share your seed phrase to protect your funds from a quantum attack is a scam. No genuine security upgrade has ever required a customer to do any of those things, and no genuine upgrade needs you to act in the next few minutes. In India, you can report crypto fraud to the National Cyber Crime Reporting Portal at cybercrime.gov.in or by calling 1930.

**Check exchange access before anything else.** If you hold Monero on an exchange, the near-term question is not quantum computing — it is whether the exchange still lists it and until when withdrawals remain open. KuCoin's withdrawal window for XMR closes on 31 December 2026 at 8:00 UTC. Check the exchange's own announcements rather than social media posts, and do not leave a withdrawal to the last day.

**The tax rules are unchanged.** Crypto gains in India are still taxed at a flat 30% plus a 4% cess, losses cannot be set off against other income, and most transfers still attract 1% TDS under Section 194S. A research proposal on the Monero network does not change a single Indian rule, and it does not change the tax treatment of anything you hold. Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing.

**Watch the dates, not the price.** The roadmap will become a real story when it gains the things it currently lacks: a date for stage one, a team assigned to the work, and funding to pay for it. Tevador presented the same three-stage plan to the Monero Research Lab in April — at its meetings on 1 and 8 April — and Monero developer jberman proposed hiring a dedicated research team for the full post-quantum protocol once FCMP++ is finished. The December announcement accelerates the discussion; it does not yet accelerate the work.

## Why This Story Matters Anyway

It would be easy to dismiss a roadmap with no dates as a non-event, and in one sense that is right: nothing has shipped, nothing has changed for holders, and the price bounce will be forgotten by next week. But the announcement matters for a different reason — it shows how the quantum conversation is spreading beyond Bitcoin.

A week ago, the quantum story was about Bitcoin's old wallets and a handful of institutional responses: an NSA warning, a Binance funding program, a custody migration at River, and a research experiment that put seven quantum-safe transactions on Bitcoin's chain. Now the same conversation has reached the privacy coins, where the problem is harder because the privacy itself is at stake. Monero's answer is not a press release with a dollar figure attached; it is a public research document that names its trade-offs, admits what it does not know, and asks for the work to be accelerated. That is a healthier response than a reassurance, and it is the kind of document worth reading in full rather than through a headline.

The right way to read this story is the same way the roadmap itself reads: as the beginning of a long engineering project, published in public, with its costs stated upfront. Not as a reason to buy or sell anything, and not as proof that Monero is now quantum-proof — it is not — but as evidence that the people who build these networks are taking the threat seriously enough to plan for it in the open, one stage at a time.

## Frequently Asked Questions

### What is Monero's post-quantum roadmap?

It is a three-stage plan published on 5 December 2026 by Monero contributor tevador, and announced the same day by Monero's official X account as a top priority with an accelerated timeline. Stage one implements FCMP++ and Carrot, which are classical privacy upgrades. Stage two, "some time later", adds Jamtis addresses with post-quantum privacy. Stage three, also "some time later", moves Monero to a fully post-quantum protocol, migrating old coins through a "post-quantum turnstile". None of the three stages has a date, a budget or a named owner — it is a research issue, not deployed code.

### Is Monero quantum-safe today?

No. Monero's current signatures and privacy protections are classical cryptography, and the roadmap's first stage does not change the signature mathematics at all — it improves privacy and key handling using the same kind of cryptography Monero already uses. The post-quantum protections only begin at stage two, and the full protocol is stage three, with no schedule published. For an Indian user, nothing needs to be done today: there is no upgrade to install and no migration to join, and any message telling you to urgently move your XMR to a "safe" address is a scam. Indian tax rules are unchanged — crypto gains are taxed at a flat 30% plus a 4% cess, losses cannot be set off, and most transfers attract 1% TDS. Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing.

### Why is the quantum problem harder for a privacy coin like Monero?

Because Monero's privacy is retroactive. Bitcoin's risk is mostly about coins whose public keys are visible: a future quantum computer could work backwards to the private key and spend them. Monero hides the sender, the receiver and the amount in every transaction, so a quantum computer that breaks its cryptography could do more than steal coins — it could unmask years of past transactions that were supposed to stay private forever. That is why the roadmap needs a migration design, the "post-quantum turnstile", that lets a holder prove ownership of an old output and mint a replacement under the new rules, rather than simply swapping in a new signature scheme.

## Keep Learning

- [KuCoin to Delist Monero (XMR) on 30 November: India Guide](/blog/kucoin-delists-monero-xmr-india-guide)
- [Quantum-Safe Bitcoin Transactions (PQSB): India Guide](/blog/quantum-safe-bitcoin-pqsb-india-guide)
- [Can AI Break Bitcoin? Riemann Hypothesis Explained](/blog/can-ai-break-bitcoin-riemann-hypothesis-india-guide)
