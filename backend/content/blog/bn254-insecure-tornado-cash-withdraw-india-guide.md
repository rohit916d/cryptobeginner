---
noindex: true
title: "BN254 Declared Insecure: Tornado Cash Users Told to Withdraw"
category: "Security"
excerpt: "The Ethereum Foundation says BN254, the curve behind Tornado Cash's privacy proofs, is now insecure. What it means for Indian users, and how to withdraw safely."
read_time: 9
author: Crypto Beginner Editorial Team
cover_image: "/covers/security.jpg"
created_at: "2026-12-07T21:46:21+00:00"
faqs:
  - question: "What is BN254, and why has the Ethereum Foundation called it insecure?"
    answer: "BN254 is an elliptic curve used to verify zero-knowledge proofs — the cryptographic checks that confirm a withdrawal from a privacy protocol such as Tornado Cash is legitimate without revealing which deposit it came from. Ethereum has used it since 2017, when the pairing precompile was introduced. On 6 December 2026, Ethereum Foundation researchers Justin Drake and Antonio Sanso wrote that BN254 'should now be treated as insecure, including against classical, non-quantum attackers.' The concern is that an attacker could forge a proof and withdraw funds they never deposited. No attack has been published and no theft has been reported; the warning is precautionary, based on undisclosed advances in cryptanalysis, and on the fact that the curve's estimated security had already fallen well below its original design level."
  - question: "Do Indian Ethereum holders need to do anything about the BN254 warning?"
    answer: "If you hold ETH in an ordinary wallet or on an Indian exchange, no. The Ethereum Foundation has said the Ethereum mainnet is unaffected, ETH in normal wallets is not at risk, and most Ethereum applications remain unaffected — BN254 is used by specific privacy protocols and proof systems, not by everyday wallets or exchanges. The action applies only to people with deposits in Tornado Cash, Railgun or Privacy Pools, who are advised to withdraw calmly over the coming weeks, one transaction per deposit, to a wallet they control, using a fresh address each time. Be very careful with any message, email or Telegram post offering to help you withdraw or recover funds — fake sites and fake recovery services are the scam pattern the Foundation itself warned about. If you are a victim of such a fraud, report it at cybercrime.gov.in or call 1930. Indian tax rules are unchanged: crypto gains are taxed at a flat 30% plus a 4% cess, losses cannot be set off, and most transfers attract 1% TDS. Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing."
  - question: "Is this the same as the quantum-computing threat to crypto?"
    answer: "No, and the distinction matters. The quantum threat is about a future computer breaking the cryptography that protects Bitcoin and Ethereum addresses. The BN254 warning is about a specific curve that is already considered weak against ordinary, classical attackers — no quantum computer is needed. Ethereum co-founder Vitalik Buterin has put BN254's effective security at around 78 bits even before any new attacks, down from the 128 bits it was originally designed for, and has speculated that rumoured breakthroughs could push it toward 60 bits. That is why the Foundation acted now, even though no attack has been demonstrated. The two stories share a week — the NSA's 2 December advisory and Ethereum's pq-devnet-2 testnet both concern quantum readiness — but BN254 is a separate, classical cryptography problem with its own fix: stop relying on the curve, and move funds out of the protocols that depend on it."
---

# BN254 Declared Insecure: Tornado Cash Users Told to Withdraw

On Sunday, 6 December 2026, the Ethereum Foundation issued a warning that landed like a small earthquake in the cryptography world: BN254, an elliptic curve that has underpinned zero-knowledge proofs on Ethereum since 2017, "should now be treated as insecure, including against classical, non-quantum attackers." The BN254 warning matters because it is not about a distant quantum future — it is about a piece of cryptography in use today, securing hundreds of millions of dollars in privacy protocols, and the Foundation's advice to users is concrete: Tornado Cash depositors should calmly withdraw their funds over the coming weeks. This guide explains what BN254 is, what the warning actually says, who is affected, who is not, and what Indian users should — and should not — do about it.

> **Educational content only.** This is not financial advice. Crypto markets are volatile — never invest money you can't afford to lose. This guide explains a security advisory published on 6 December 2026; it does not recommend buying, selling or holding any asset, and it is not legal advice.

## What BN254 Is, in Plain Language

Every time you withdraw from a privacy protocol such as Tornado Cash, the protocol has to check one thing: did this person actually make a deposit, without revealing which deposit it was? That check is a zero-knowledge proof — a piece of mathematics that proves a statement is true without revealing the details behind it. BN254 is the elliptic curve that makes those proofs work. It was introduced in 2005, and Ethereum built it into the network in 2017 through the pairing precompile, the built-in operation that lets smart contracts verify these proofs cheaply.

Think of BN254 as the lock on a safe-deposit system. The lock was designed to provide 128 bits of security — a number that describes how much computing effort an attacker would need to break it. Over the years, research chipped away at that number. Work published in 2015 and 2016 cut the effective security to around 100 bits, and Ethereum co-founder Vitalik Buterin has put it at around 78 bits even without accounting for any newly discovered attacks. The Foundation's warning is the moment the people who maintain the system said, in effect, that the lock can no longer be trusted.

The warning matters beyond Tornado Cash because BN254 is embedded in a whole family of systems. According to The Register's report on 7 December, the curve is used broadly across the Ethereum ecosystem, including the Tornado Cash mixer, the Railgun smart-contract privacy system, and the private balance and payments system Privacy Pools. Rollups and cross-chain bridges that verify proofs with BN254 are also affected. And unlike a normal software bug, this one cannot simply be patched: the contracts are immutable, meaning their code cannot be changed after deployment. As TechTimes noted, that immutability was confirmed in November 2024, when a US appeals court held that immutable contracts are not property the Treasury could sanction.

## What the Ethereum Foundation Actually Said

The advisory was published on Sunday 6 December by Ethereum Foundation researchers Justin Drake and Antonio Sanso. Its central sentence, quoted by Cointelegraph, The Register and CoinMarketCap, is: "BN254 should now be treated as insecure, including against classical, non-quantum attackers." The phrase "including against classical attackers" is doing important work. It means the problem does not depend on quantum computers, which do not yet exist at the scale needed to break this cryptography. It means an attacker with enough ordinary computing power could, in principle, break it today.

Drake put the stakes bluntly on X, as reported by Cointelegraph: "The BN254 curve can no longer be trusted. BN254 has been the bedrock of curve-based SNARKs on Ethereum since the introduction of the pairing precompile in 2017. For nine years it has served us well. This is the end of an era." He also warned, according to TechTimes, that there is now a "material chance" that draining Tornado Cash with a single forged proof "costs far less in compute than the hundreds of millions of dollars it currently secures."

The mechanism of the risk is forgery. If an attacker can forge a zero-knowledge proof, the Tornado Cash contract would accept a withdrawal from someone who never deposited anything — the contract cannot tell a genuine proof from a fake one if the underlying curve is broken. That is a failure of what cryptographers call soundness: a cheating prover getting a false statement accepted. The Register explained it plainly: an attacker able to forge these proofs could potentially authorise fraudulent withdrawals from affected privacy systems, or exploit bridges that rely on them.

At the same time, the Foundation was careful about what it did not claim. No attack has been published. No theft has been reported. No deadline was set for withdrawals. The advisory is based on undisclosed advances in cryptanalysis — work by AI-assisted researchers that found weaknesses in internet cryptography — and the affected algorithms and attack methods remain undisclosed. Buterin himself said the warning is not based on any new attack or direct knowledge of a rumoured breakthrough, according to Cointelegraph. The warning is precautionary, and it is based partly on the curve's already-weak estimated security: if the real number is around 78 bits, and rumoured breakthroughs could push it toward 60 bits, as Buterin speculated, then the margin of safety is gone even before anyone proves an attack works.

## The Numbers at Stake

Tornado Cash held roughly 306,483 ETH — about $444 million — in its four ETH pools at noon ET on 6 December, according to Blockonomi figures cited by TechTimes. Cointelegraph, citing DefiLlama, put the total value locked at $480 million at the time of writing. About 5,150 ETH was withdrawn from the two largest pools in the hours after the advisory, according to the same Blockonomi data — an early sign that depositors were acting on the advice, calmly rather than in a panic.

The market reaction was sharp for the tokens most closely tied to the affected protocols. CoinMarketCap reported that Tornado Cash's TORN token fell 18.7% and Railgun's RAIL token fell 8.8% over 24 hours, while Ethereum itself rose 9.9% over the same period. That split tells the story: the market treated this as a problem for specific privacy protocols, not for Ethereum as a whole.

| System | BN254 role | What the Foundation advised |
|---|---|---|
| Tornado Cash | Verifies withdrawal proofs | Withdraw calmly over coming weeks, one transaction per deposit |
| Railgun | Privacy transactions rely on BN254 | Follow the app's own guidance; users told to review defences |
| Privacy Pools | Private balances and payments | Follow the app's own guidance |
| Rollups and bridges using BN254 | Proof verification | Re-examine defences |
| Ethereum mainnet and ordinary wallets | Not dependent on BN254 | No action needed |

## How to Withdraw, According to the Foundation

The Foundation's withdrawal advice is specific, and it is worth following exactly rather than improvising. The guidance, as reported by The Register, CoinMarketCap and TechTimes, is:

1. **Withdraw calmly, over the coming weeks.** The Foundation's words, quoted by The Register, were: "Tornado Cash users are recommended to calmly withdraw their funds in the coming weeks. Do not panic and do not rush: withdrawal is one transaction per deposit." There is no deadline and no reported theft, so a rushed withdrawal is more dangerous than a slow one — rushed users make mistakes, and mistakes are what scammers exploit.
2. **Withdraw to a wallet you control, using a fresh address for each transaction.** Each deposit needs its own withdrawal transaction, and each withdrawal should go to a different fresh address. That preserves the privacy the protocol was designed for, and it keeps your funds under your own keys.
3. **Never share your deposit note.** The note is the secret credential that controls access to your funds — it is, in effect, the key to the deposit. No legitimate party will ever ask for it. The Foundation warned users to enter the note only into a Tornado Cash interface they trust.
4. **Expect fake sites and fake recovery services.** The Foundation explicitly warned depositors to beware of fake sites and recovery services, and CoinMarketCap repeated the warning. This is the most likely way an ordinary user loses money in this episode: not through a forged cryptographic proof, but through a convincing fake website or a Telegram message offering to "help" recover funds. If anyone offers to withdraw your funds for you, or asks for your note, it is a scam.

## Railgun, Privacy Pools, Linea and Base

Tornado Cash is the headline, but it is not the only system affected. Railgun and Privacy Pools also depend on BN254, and their users were told to follow those apps' own guidance, according to CoinMarketCap. Rollups, bridges and other applications that use BN254 proofs on any chain were told to re-examine their defences, while the Foundation said most Ethereum applications remain unaffected.

Two major Layer 2 networks responded quickly. According to Odaily's 7 December report, both Linea and Base use BN254 in their proof systems, and both projects responded in succession after the warning, explaining the impact on their existing architectures and announcing migration plans. That is the pattern to expect across the ecosystem: a period of assessment, followed by migration to stronger cryptography — most likely BLS12-381, the curve Ethereum has already been transitioning toward, although Buterin noted that even BLS12-381 may not withstand nation-state-level attackers, according to Odaily.

The scale of that migration is the real story of this warning. BN254 has been the bedrock of curve-based SNARKs on Ethereum for nine years, as Drake said. Replacing it means auditing every protocol that depends on it, writing new proof systems, and in some cases accepting that immutable contracts cannot be upgraded at all. Tornado Cash's contracts cannot be patched — that is why the advice is to withdraw, not to wait for a fix.

## The Debate: How Breakable Is BN254, Really?

Not everyone agrees with the Foundation's assessment, and the disagreement is worth understanding because it shows how cryptography warnings actually work. Charles Guillemet, a cryptographer and the departing chief technology officer of hardware wallet maker Ledger, argued that Buterin's estimate of 78 bits of security appeared to rely on research that had yet to be reviewed, and failed to account for the enormous amount of computer memory required to carry out such an attack, according to Cointelegraph. In other words, the attack may be far more expensive in practice than the bit-count suggests, because breaking the curve needs not just computing time but vast amounts of memory.

Buterin's own framing, quoted by Cointelegraph, captures the uncertainty: "Hence, it seems likely that bn254 is safe for pocket change but breakable at very high cost, and there's a lot of uncertainty about exactly where the line is." That is an honest statement of the position. Nobody has published an attack. Nobody has demonstrated a forgery. The Foundation's judgement is that the margin of safety has shrunk enough — from 128 bits at design, to about 100 bits after 2016 research, to perhaps 78 bits now, and possibly toward 60 bits if the rumoured advances are real — that treating the curve as insecure is the responsible course, even while the exact cost of an attack remains unknown.

This is also why the warning distinguishes between "pocket change" and hundreds of millions of dollars. A curve that is safe for a small amount may not be safe for a pool holding $444 million, because the reward for breaking it grows with the amount at stake. Drake's point about the "material chance" that draining Tornado Cash costs less than the funds it secures is exactly that calculation: the attacker's incentive is the size of the prize.

## What This Does Not Mean

The week's coverage has blurred the lines between several different cryptography stories, so it is worth being precise about the limits of this warning:

- **It is not a quantum-computing story.** The BN254 weakness is classical. No quantum computer is needed, and the warning is separate from the quantum threat that dominated the week's headlines — the NSA's 2 December advisory, and Ethereum's pq-devnet-2 testnet targeted for 8 December, which we covered in our earlier guide. Those are about a future machine; BN254 is about a curve that is weak today.
- **It does not affect the Ethereum mainnet.** The Foundation said the core Ethereum network is not at risk, and ETH stored in ordinary wallets is not affected. Most Ethereum applications remain unaffected, according to CoinMarketCap's report of the advisory.
- **It does not mean a theft has happened.** No theft has been reported, no attack has been published, and no deadline has been set. The warning is precautionary, and the withdrawal advice is measured — calmly, over weeks, one transaction per deposit.
- **It does not settle the debate.** Cryptographers disagree about the true cost of an attack, and the Foundation's own researchers have been careful to frame the warning as a judgement about risk, not a claim of a demonstrated break.

## What It Means for Indian Users

For most Indian crypto users, the answer is simple: nothing to do. If you hold ETH in an ordinary wallet or on an Indian exchange such as CoinDCX, WazirX or ZebPay, the BN254 warning does not touch your funds. The curve is not used by everyday wallets or exchanges, and the Ethereum mainnet is unaffected. Do not let any message telling you to move your ETH to a "safe" address rush you into action — that is the scam pattern of the week, and it has nothing to do with this advisory.

If you do have funds in Tornado Cash, Railgun or Privacy Pools, the Foundation's advice applies to you directly: withdraw calmly over the coming weeks, one transaction per deposit, to a wallet you control, using a fresh address each time, and never share your deposit note. Be aware that privacy mixers face serious regulatory scrutiny in India and globally — Tornado Cash was sanctioned by the US Treasury in 2022, and Indian users should understand that using or withdrawing from such protocols carries legal and tax complexity under Indian law, including the Prevention of Money Laundering Act and FEMA. This guide is not legal advice; if you have funds in these protocols, consider speaking to a qualified professional about your specific situation before acting.

Indian tax rules are unchanged by this advisory. Crypto gains are taxed at a flat 30% plus a 4% cess, losses cannot be set off against other income, and most transfers attract 1% TDS. Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing.

The broader lesson for Indian users is about where the real risk sits in weeks like this one. The week's headlines have been about quantum computers and broken cryptography, but the losses that actually happen to ordinary users come from fake websites, fake recovery services and urgent messages telling them to move funds. The Foundation's own warning says as much: expect fake sites, trust only interfaces you know, and never share the credential that controls your money. If you are a victim of such a fraud, report it at cybercrime.gov.in or call 1930.

## Frequently Asked Questions

**What is BN254, and why has the Ethereum Foundation called it insecure?**
BN254 is an elliptic curve used to verify zero-knowledge proofs — the cryptographic checks that confirm a withdrawal from a privacy protocol such as Tornado Cash is legitimate without revealing which deposit it came from. Ethereum has used it since 2017, when the pairing precompile was introduced. On 6 December 2026, Ethereum Foundation researchers Justin Drake and Antonio Sanso wrote that BN254 "should now be treated as insecure, including against classical, non-quantum attackers." The concern is that an attacker could forge a proof and withdraw funds they never deposited. No attack has been published and no theft has been reported; the warning is precautionary, based on undisclosed advances in cryptanalysis, and on the fact that the curve's estimated security had already fallen well below its original design level.

**Do Indian Ethereum holders need to do anything about the BN254 warning?**
If you hold ETH in an ordinary wallet or on an Indian exchange, no. The Ethereum Foundation has said the Ethereum mainnet is unaffected, ETH in normal wallets is not at risk, and most Ethereum applications remain unaffected — BN254 is used by specific privacy protocols and proof systems, not by everyday wallets or exchanges. The action applies only to people with deposits in Tornado Cash, Railgun or Privacy Pools, who are advised to withdraw calmly over the coming weeks, one transaction per deposit, to a wallet they control, using a fresh address each time. Be very careful with any message, email or Telegram post offering to help you withdraw or recover funds — fake sites and fake recovery services are the scam pattern the Foundation itself warned about. If you are a victim of such a fraud, report it at cybercrime.gov.in or call 1930. Indian tax rules are unchanged: crypto gains are taxed at a flat 30% plus a 4% cess, losses cannot be set off, and most transfers attract 1% TDS. Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing.

**Is this the same as the quantum-computing threat to crypto?**
No, and the distinction matters. The quantum threat is about a future computer breaking the cryptography that protects Bitcoin and Ethereum addresses. The BN254 warning is about a specific curve that is already considered weak against ordinary, classical attackers — no quantum computer is needed. Ethereum co-founder Vitalik Buterin has put BN254's effective security at around 78 bits even before any new attacks, down from the 128 bits it was originally designed for, and has speculated that rumoured breakthroughs could push it toward 60 bits. That is why the Foundation acted now, even though no attack has been demonstrated. The two stories share a week — the NSA's 2 December advisory and Ethereum's pq-devnet-2 testnet both concern quantum readiness — but BN254 is a separate, classical cryptography problem with its own fix: stop relying on the curve, and move funds out of the protocols that depend on it.

## Keep Learning

- [Ethereum Post-Quantum Devnet Targets 65,536 Validators](/blog/ethereum-pq-devnet-2-post-quantum-india-guide) — the other half of this week's cryptography story: Ethereum's quantum-safe testnet, what it measures, and why it changes nothing for holders today.
- [How Stolen Crypto Gets Traced](/blog/how-stolen-crypto-traced-india-guide) — how investigators follow stolen funds across chains and mixers, and why privacy protocols are under such close scrutiny.
- [CERT-In Warns of AI-Assisted Crypto Attacks](/blog/cert-in-crafty-falcon-ai-crypto-warning-india-guide) — India's own cyber agency warned in November that AI-assisted attackers are targeting crypto exchanges — the same wave of advances behind this week's cryptography warnings.
