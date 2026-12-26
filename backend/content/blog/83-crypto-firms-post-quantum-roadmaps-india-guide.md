---
noindex: true
title: "83 Crypto Firms Pledge Post-Quantum Security Roadmaps"
category: "Security"
excerpt: "Coinbase, PayPal, Ripple and 80 other crypto firms pledged to publish post-quantum security roadmaps. What the promise means — and does not — for India."
read_time: 9
author: Crypto Beginner Editorial Team
cover_image: "/covers/security.jpg"
created_at: "2026-12-10T12:45:00+00:00"
faqs:
  - question: "What did the 83 crypto firms actually promise?"
    answer: "In a joint letter released by the Blockchain Association on 9 December 2026, 83 crypto and blockchain companies committed to three things: supporting open research and technical collaboration on quantum-resistant solutions, building on the US National Institute of Standards and Technology post-quantum cryptography standards where they apply, and developing and publicly sharing post-quantum roadmaps for the products, services and infrastructure they operate. The letter sets no deadlines and creates no enforcement mechanism, so it is a public commitment to publish plans — not a guarantee that any specific upgrade will ship by a specific date."
  - question: "Does this mean quantum computers can break Bitcoin today?"
    answer: "No. No quantum computer capable of breaking the cryptography used by Bitcoin or other major cryptocurrencies is known to exist today, and no such attack on a live wallet has been demonstrated. A Google Quantum AI and KTH Royal Institute of Technology paper published on 8 December estimated that a future network of advanced quantum machines could, in theory, recover a private key in about 21 seconds — but the researchers and industry groups stressed that the required hardware does not exist yet. The pledge is about preparing in advance, because migrating a whole ecosystem takes years."
  - question: "What should Indian crypto users do about post-quantum security?"
    answer: "For most Indian beginners, the practical steps are ordinary security hygiene rather than any urgent migration: use FIU-registered exchanges, keep your seed phrase offline and never share it, enable strong two-factor authentication, and be suspicious of anyone using quantum fear to sell you a coin, a wallet or a migration service. When exchanges and wallet providers publish their post-quantum roadmaps, those documents will explain whether any action is needed from users and on what timeline. Until a provider you actually use announces a specific change, there is nothing to migrate. Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing."
---

# 83 Crypto Firms Pledge Post-Quantum Security Roadmaps

Post-quantum security moved from a research topic to an industry-wide public commitment this week. On Wednesday 9 December 2026, the Blockchain Association, a US crypto trade group, released a joint letter signed by 83 crypto and blockchain companies — including Coinbase, PayPal, Ripple, Kraken's parent Payward, OKX and Crypto.com — pledging to publish post-quantum security roadmaps for the products and infrastructure they operate. Reuters and CoinDesk both reported the letter on 9–10 December. For Indian readers who have watched quantum headlines drive a sharp sell-off this month, the obvious questions are: what exactly did these firms promise, why now, and does any of it change what a beginner in India should do today?

This guide answers those questions in plain language. It explains what post-quantum cryptography is, what the joint letter does and does not commit its signatories to, why the timing matters, and how to tell a real security roadmap from a press release. It is an explainer, not a recommendation, and it makes no prediction about prices or about any coin.

> **Educational content only.** This is not financial advice. Crypto markets are volatile, and security headlines can be exaggerated — this guide explains reported events, not what you should do with your money.

## What Happened: The Letter at a Glance

The facts, as reported on 9–10 December 2026 by Reuters, CoinDesk, Decrypt and The Block, are:

| Detail | What was reported |
| --- | --- |
| Date | Joint letter released Wednesday 9 December 2026 |
| Organiser | Blockchain Association, a US crypto trade group |
| Signatories | 83 crypto and blockchain companies |
| Named signatories | Coinbase, PayPal, Block, Ripple, Payward (Kraken's parent), OKX, Crypto.com, Anchorage Digital, BitGo, MetaMask, Phantom, Aave Labs, Uniswap Labs, Grayscale, Paradigm, Pantera Capital, a16z Frontier |
| Core promise | Publish post-quantum roadmaps for the products, services and infrastructure each firm operates |
| Standards basis | US National Institute of Standards and Technology (NIST) post-quantum cryptography standards, where they apply |
| Deadlines | None set in the letter |
| Enforcement | None — it is a voluntary industry commitment, not addressed to any regulator |

The breadth of the list is the point. As CoinDesk noted, the commitment covers companies that safeguard customer funds, process transactions and develop the blockchain networks themselves. Exchanges, custodians, wallet providers, decentralised finance developers, asset managers and venture investors all signed the same short letter. That mix matters because post-quantum migration is not something one company can do alone: an exchange, a wallet, a custodian and a blockchain network all have to move in a compatible way, or users end up stranded between systems that no longer understand each other.

## What Is Post-Quantum Cryptography, in Simple Terms?

Almost all crypto security rests on digital signatures. When you send Bitcoin or Ether, your wallet uses your private key to create a signature that proves you authorised the transaction, without revealing the key itself. The mathematics behind those signatures — for Bitcoin, an elliptic curve called secp256k1 — is designed so that working backwards from your public key to your private key is practically impossible for ordinary computers.

A sufficiently powerful quantum computer changes that calculation. Quantum machines process information in a fundamentally different way, and a well-known quantum method called Shor's algorithm could, in principle, solve the maths behind today's signatures far faster than any classical computer. That is the long-term risk: if such a machine existed, an attacker who knew your public key might be able to derive your private key and spend your coins.

Post-quantum cryptography is the family of replacement signature schemes designed to resist that attack. Instead of relying on the maths quantum computers are good at, these schemes rely on different problems — such as hash functions — that are believed to stay hard even for quantum machines. NIST, the US standards body, has spent years evaluating and standardising such schemes, which is why the joint letter points to NIST standards as the common foundation. Building on shared standards means different firms' upgrades are more likely to work together.

Two facts keep this in proportion. First, no quantum computer capable of breaking Bitcoin's cryptography is known to exist today, and no attack on a live crypto wallet has ever been demonstrated. Second, migration takes a long time: networks, wallets, exchanges and users all have to upgrade, and old coins have to be moved to new address types. The industry argument for starting now is not that the threat has arrived, but that the preparation cannot be done overnight if it ever does.

## Why the Letter Came This Week

The timing was not random. The pledge landed at the end of a jittery week for crypto security, and understanding that sequence explains why 83 firms signed the same letter on the same day.

**US agencies pushed first.** On 2 December, the US National Security Agency urged owners and operators of national security systems to accelerate their move to post-quantum cryptography, warning that delay could expose sensitive data and raise costs. The Blockchain Association said its letter followed a joint statement from the Office of the National Cyber Director, the NSA and the Cybersecurity and Infrastructure Security Agency on AI advances and cryptographic security. In other words, the crypto industry was responding to a signal from the US government that the migration clock is ticking faster than many assumed.

**A Google paper sharpened the debate.** On 8 December, researchers from Google Quantum AI and Sweden's KTH Royal Institute of Technology published a paper estimating that a future network of advanced quantum computers could recover a Bitcoin private key in about 21 seconds once a public key is known. The estimate assumed hardware that does not exist — up to 13 quantumly networked machines, or 37 classically networked ones, of a type yet to be developed — and the Bitcoin Security Consortium stressed that the paper is a theoretical resource estimate with no new machine or experiment. Even so, the headline number travelled fast, and it arrived after a sell-off in which Bitcoin fell from around $60,000 to near $41,000 in the first days of December, partly on quantum and AI-related fears.

**Individual firms had already started moving.** Coinbase chief executive Brian Armstrong had declared a company-wide "Code Red" on quantum cryptography, a step covered in an earlier guide on this site. Ripple chief executive Brad Garlinghouse said a quantum-safe XRP Ledger target of 2028 is "no longer soon enough." The Ethereum Foundation has said it aims for comprehensive post-quantum security before the end of 2027. Casper's team told Decrypt it is targeting quantum-safe mainnet accounts in the first half of 2027, most likely the first quarter. Bitcoin developers, meanwhile, have published an initial design for quantum-resistant transactions, with draft proposals targeted for the end of January 2027.

Seen against that backdrop, the joint letter is best understood as coordination. Individual firms were already announcing their own plans, at different speeds, with different technology choices. A shared commitment to open research, NIST standards and published roadmaps is an attempt to make those separate efforts add up to an ecosystem-wide migration instead of 83 incompatible ones.

## What the Pledge Does — and Does Not — Promise

This is the part beginners most need to read carefully, because a pledge to publish a roadmap is not the same thing as a finished upgrade.

**What it does promise.** Three commitments, in the letter's own terms as quoted by Decrypt: support open research and technical collaboration on quantum-resistant solutions; build on NIST post-quantum standards where they apply; and develop and publicly communicate post-quantum roadmaps for the products, services and infrastructure each signatory operates. Public roadmaps are genuinely useful. They let users, developers and regulators see what each firm plans to change, in what order, and — once dates are attached — by when. They also create a public record against which firms can later be judged.

**What it does not promise.** The letter sets no deadlines. It is not addressed to any government agency, and no regulator can enforce it. It does not require any firm to ship a specific upgrade, adopt a specific algorithm, or complete a migration by a specific year. As one analysis of the letter put it, this is a pledge to make plans, not yet a pledge to ship them. A firm could sign the letter, publish a vague roadmap, and still be years from any user-visible change — and nothing in the letter would have been broken.

**Why sign anyway?** Public commitments change incentives even without enforcement. Once 83 competitors have promised roadmaps, a firm that publishes nothing stands out. Customers who hold large balances — funds, companies, wealthy individuals — increasingly ask custodians and exchanges about quantum readiness, and a published roadmap is the answer those customers can check. There is also a defensive reason: if a future quantum breakthrough ever did threaten today's signatures, the firms that prepared early would be the ones whose customers' funds were already protected.

The honest summary is that the letter is a meaningful coordination signal and a weak guarantee. Both halves of that sentence matter. Dismissing it as pure public relations ignores the real engineering already under way at several signatories. Treating it as proof that crypto is now quantum-safe would be a serious misunderstanding — no roadmap has been published under this letter yet, let alone implemented.

## What It Means for Indian Crypto Users

For Indian beginners, the practical implications are narrower than the headlines suggest — and mostly reassuring.

**Nothing needs to change in your wallet today.** No signatory has announced that users must move coins, create new addresses or install anything because of this letter. If an exchange or wallet you use later publishes a roadmap that does require action, it will come with specific instructions and timelines through official channels. Be very suspicious of anyone contacting you now — by WhatsApp, Telegram, email or phone — claiming you must urgently "migrate" your crypto to a quantum-safe address they provide. That is a classic scam pattern dressed in this week's headline, and genuine providers do not ask you to send coins to an address supplied in a message.

**Watch the providers you actually use.** The useful question is not whether 83 firms signed a letter in Washington, but whether the exchange or wallet holding your crypto publishes a clear roadmap in the coming months. Indian exchanges serving local users must be registered with FIU-IND as reporting entities; that registration remains one of the few concrete checks a beginner can make before trusting a platform. A published post-quantum roadmap, when it appears, will be another such check — evidence that the provider is planning for a known long-term risk rather than ignoring it.

**Keep the ordinary security basics.** Quantum risk is a future, theoretical threat. The losses Indian users actually suffer today come from ordinary causes: phishing sites, fake support accounts, shared seed phrases, weak passwords and transfers to scammers. A hardware wallet or a reputable software wallet, a seed phrase written down offline and never typed into a website, strong unique passwords and app-based two-factor authentication protect you against the attacks that exist now. No post-quantum roadmap substitutes for those habits.

**Tax and records are unchanged.** None of this affects Indian tax treatment. Gains from virtual digital assets in India are taxed at a flat 30%, with no set-off of losses against other income, and a 1% TDS applies on sell and transfer transactions above the threshold limits. If future migrations ever require moving coins between your own wallets, keep records of every transfer so you can show it was a move, not a sale. Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing.

**Prices are a separate question.** Quantum headlines moved prices sharply this month — down on fear, back up as the fear eased — but a security pledge does not determine what any coin is worth. Bitcoin briefly reclaimed $50,000 this week and then retreated again, even as the industry letter was being signed. Treat security news as information about the technology's long-term health, not as a signal to buy or sell anything.

## What to Watch Next

Three things will show whether this week's letter becomes real engineering or remains a press release.

**The first published roadmaps.** The letter's whole value rests on documents that do not exist yet. Watch whether major signatories — especially the exchanges and wallet providers Indian users actually use — publish roadmaps with named algorithms, milestones and dates, or only general statements of intent. Specificity is the difference between a plan and a slogan.

**Bitcoin's draft proposals in January.** Bitcoin is the hardest migration in crypto because there is no company that can upgrade it; developers, miners, node operators, exchanges and holders must all move together. Draft proposals for quantum-resistant transactions are targeted for the end of January 2027. Whether those drafts arrive on time, and how the community receives them, will say more about Bitcoin's quantum readiness than any industry letter.

**Network-level targets in 2027.** Casper is targeting quantum-safe accounts in the first half of 2027, the Ethereum Foundation aims for comprehensive post-quantum security before the end of 2027, and Solana's post-quantum working group has set its own 2027 targets, covered in an earlier guide on this site. Each deadline met or missed will calibrate how seriously to take the next promise.

None of these is a prediction. They are the checkpoints that will turn a one-day headline into a measurable track record — and for a beginner, learning to check promises against later delivery is worth more than reacting to any single announcement.

## Frequently Asked Questions

**What did the 83 crypto firms actually promise?**
In a joint letter released by the Blockchain Association on 9 December 2026, 83 crypto and blockchain companies committed to three things: supporting open research and technical collaboration on quantum-resistant solutions, building on the US National Institute of Standards and Technology post-quantum cryptography standards where they apply, and developing and publicly sharing post-quantum roadmaps for the products, services and infrastructure they operate. The letter sets no deadlines and creates no enforcement mechanism, so it is a public commitment to publish plans — not a guarantee that any specific upgrade will ship by a specific date.

**Does this mean quantum computers can break Bitcoin today?**
No. No quantum computer capable of breaking the cryptography used by Bitcoin or other major cryptocurrencies is known to exist today, and no such attack on a live wallet has been demonstrated. A Google Quantum AI and KTH Royal Institute of Technology paper published on 8 December estimated that a future network of advanced quantum machines could, in theory, recover a private key in about 21 seconds — but the researchers and industry groups stressed that the required hardware does not exist yet. The pledge is about preparing in advance, because migrating a whole ecosystem takes years.

**What should Indian crypto users do about post-quantum security?**
For most Indian beginners, the practical steps are ordinary security hygiene rather than any urgent migration: use FIU-registered exchanges, keep your seed phrase offline and never share it, enable strong two-factor authentication, and be suspicious of anyone using quantum fear to sell you a coin, a wallet or a migration service. When exchanges and wallet providers publish their post-quantum roadmaps, those documents will explain whether any action is needed from users and on what timeline. Until a provider you actually use announces a specific change, there is nothing to migrate. Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing.

## Keep Learning

- [Post-Quantum Crypto Warning Explained for India](/blog/post-quantum-crypto-warning-india-guide) — the earlier warning that started this month's quantum debate, and what it did and did not claim about today's wallets.
- [Coinbase Code Red on Post-Quantum Security Explained](/blog/coinbase-code-red-post-quantum-india-guide) — how one major exchange framed its own quantum response before the industry-wide letter.
- [Bitcoin Security Consortium and Post-Quantum Security](/blog/bitcoin-security-consortium-post-quantum-india-guide) — the industry group backing Bitcoin's quantum-resistant work, and why Bitcoin's migration is the hardest of all.
