---
noindex: true
title: "Binance Moved $15B of Bitcoin to Quantum-Safe Addresses"
category: "Security"
excerpt: "Binance moved 340,525 BTC — about $15 billion — into eight hashed SegWit addresses. Galaxy Research says quantum-exposed Bitcoin fell below 7 million coins."
read_time: 11
author: Crypto Beginner Editorial Team
cover_image: "/covers/bitcoin.jpg"
created_at: "2026-12-07T09:52:00+00:00"
faqs:
  - question: "Did Binance sell $15 billion of Bitcoin?"
    answer: "No. The 340,525.76 BTC moved between cold wallets that Binance itself controls — from nine older addresses into eight new hashed SegWit addresses — and Binance has said the transfers are internal and do not affect user balances. Galaxy Research, which tracked the transfers, reported that the coins were not sent to a buyer or an exchange, and the transfer settled on 6 December, a day on which Bitcoin's price rose. A sale would look very different: coins would move to exchanges or to a buyer's wallets, and the exchange would not have published the destination addresses in advance."
  - question: "What is a hashed SegWit address, and why does it help against quantum computers?"
    answer: "A hashed SegWit address is a modern Bitcoin address type (starting with 'bc1q') in which the public key is hidden behind a cryptographic hash until the coins are actually spent. A future quantum computer running Shor's algorithm could, in theory, work backwards from a visible public key to the private key behind it — but it cannot easily do that from a hash alone. So coins sitting in these addresses are much harder to target while they stay put. The protection is partial: the moment the coins are spent, the public key is revealed on-chain, so the safety lasts only until the next transaction. Full protection needs new post-quantum signature schemes built into the Bitcoin protocol itself, which developers are working on."
  - question: "Should Indian users move their Bitcoin to a new address because of this?"
    answer: "No. Binance's move is an exchange-level custody decision about its own cold wallets, and Binance has said customers need to take no action. If you hold Bitcoin on an Indian exchange, your coins are held in the exchange's wallets, not in an address you control, so there is nothing for you to migrate. If you hold your own coins in a modern wallet, your address already hides the public key until you spend. Be very careful with any message, email or Telegram post telling you to urgently move your crypto to a 'quantum-safe' address or to 'upgrade' your wallet — that is exactly the scam pattern already circulating this week, and no genuine exchange or wallet will ever ask you to send funds or share your recovery phrase. Indian tax rules are unchanged: crypto gains are taxed at a flat 30% plus a 4% cess, losses cannot be set off, and most transfers attract 1% TDS. Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing."
---

# Binance Moved $15B of Bitcoin to Quantum-Safe Addresses

Binance moved 340,525.76 Bitcoin — about $15 billion, or roughly 1.7% of all Bitcoin in existence — into eight new hashed SegWit addresses on 6 December 2026, in the largest single quantum-driven custody move of the year. The transfer was tracked and reported by Galaxy Research on 6–7 December, and it came with a striking headline figure: the amount of Bitcoin considered exposed to quantum-computing risk fell 3.7% in a week, dropping below 7 million coins for the first time in the data series Galaxy publishes. This guide explains what Binance actually did, why a hashed address is harder for a quantum computer to attack, what the move does not fix, and what — if anything — it means for Indian users.

> **Educational content only.** This is not financial advice. Crypto markets are volatile — never invest money you can't afford to lose. This guide explains a reported on-chain event from 6–7 December 2026; it does not recommend buying, selling or holding any asset, and it is not legal advice.

## What Exactly Happened on 6 December

The facts, as reported on 6–7 December 2026 by Galaxy Research, BeInCrypto, Crypto Briefing, crypto.news, CoinTurk, U.Today and AInvest, are:

- **340,525.76 BTC moved.** Binance transferred that amount — worth about $15 billion at the prices of the day — from nine older cold-wallet addresses into eight new hashed Segregated Witness (SegWit) addresses. The transfers settled on Sunday 6 December.
- **One wallet dominated the move.** According to CoinTurk's account of the Galaxy data, a single older wallet accounted for about 248,597 BTC — roughly 73% of the total moved.
- **The coins stayed with Binance.** The transfer was internal: from cold wallets Binance says it controls to other cold wallets it says it controls. Galaxy Research reported that the coins were not sent to a buyer, and no exchange deposits were involved. Binance has said the movements are purely internal and do not affect customer accounts or balances.
- **The destinations were published in advance.** Binance announced the cold-wallet migration on 5 December and published ten specific destination addresses (starting with "bc1q") that would receive the funds, saying transfers would continue in batches over the coming days. Galaxy's tally covers eight of those ten addresses.
- **It was not a sale.** AInvest, which also tracked the transfers, put it plainly: Binance moved 1.7% of all Bitcoin, and none of it was sold. The transfer settled on a day when Bitcoin's price rose about 6.5%, according to CoinGecko data cited in the same report — the opposite of what a $15 billion sell-off would look like.

One accounting trap is worth naming, because early coverage was confusing. Some reports also described a separate cold-wallet movement of roughly $11.7 billion. As crypto.news pointed out, that movement was part of the same 340,525.76 BTC migration — not an additional transfer on top of the $15 billion total. Counting both would double-count the same coins.

## What Is a Hashed SegWit Address?

To understand why Binance chose these addresses, it helps to see what a quantum computer would actually need to attack.

Bitcoin transactions are signed with elliptic-curve signatures. A sufficiently powerful quantum computer running Shor's algorithm — a quantum method known since 1994 — could, in theory, work backwards from a visible public key to the private key behind it, and then spend the coins. The attack needs the public key. That is the whole game.

Older Bitcoin address types expose the public key the first time coins are spent from them, and the key then sits on the blockchain permanently. Modern hashed SegWit addresses work differently: the public key is hidden behind a cryptographic hash until the coins are actually spent. Recovering a public key from a hash is a far harder problem for a quantum computer than deriving a private key from a known public key, so coins in these addresses are not targetable while they sit still.

| Address type | Public key visible? | Quantum exposure while unspent |
|---|---|---|
| Older address formats (e.g. legacy P2PKH) | Yes, after the first spend from that address | Higher — the key is on-chain permanently |
| Hashed SegWit (bc1q) | No — hidden behind a hash until spent | Lower — the key is not visible to attack |
| Any address, once spent from | Yes, revealed in the spending transaction | Higher from that moment on |

Galaxy Research summed up the shift in a post on X on 6 December: "Bitcoin holders are upgrading their custody to quantum-and-AI safe addresses: hashed address formats that have not exposed the public key." Binance, it said, was the main driver of the week's drop in exposure. The same post noted that the move was not limited to one exchange — holders more broadly are upgrading custody — but Binance's transfer was by far the largest single piece.

## What Galaxy Research Found: Exposed Supply Below 7 Million BTC

The 340,525.76 BTC transfer is the headline, but Galaxy's measurement of the whole network is the more important number for understanding the trend.

- **Quantum-exposed Bitcoin fell 3.7% in a week**, to below 7 million BTC, according to Galaxy Research. "Quantum-exposed" here means coins whose public keys are already visible on-chain — the coins a future quantum computer could, in theory, target first.
- **Binance was the main driver** of that weekly drop, Galaxy said. The exchange's single internal migration accounted for the largest share of the reduction.
- **Just under 7 million BTC is still classified as quantum-exposed.** The migration moved the needle, but it did not empty the category. A large share of that remaining total is very old coins — including Satoshi-era holdings that have sat untouched for years — plus coins in addresses that have already been spent from, which exposed their keys long ago.

That context matters, because it shows the shape of the problem. The quantum risk to Bitcoin is not evenly spread. It is concentrated in a minority of coins whose keys are already public, and the industry's response so far has been to shrink that minority — first by moving large, visible holdings into hashed addresses, and eventually, if developers agree, by adding post-quantum signatures to the protocol itself.

## This Is the Execution, Not the Announcement

Readers who followed last week's news may feel they have seen this story before. On 5 December, Binance announced a Post-Quantum Support Program — a commitment of at least $10 million to post-quantum security research, developer grants, shared migration tools and live pilots — and said its cold-wallet assets would be consolidated in batches into new addresses whose public keys had never appeared on-chain. That announcement was covered in detail at the time.

This post is about what happened next: the actual movement of the coins. The announcement was a plan; the 340,525.76 BTC transfer is the plan being carried out, with on-chain evidence, exact figures and an independent measurement of the result. The distinction is the same one that mattered in earlier coverage of the Binance incident — the difference between a promised withdrawal restart and withdrawals actually resuming. Plans are news; executed transfers with verifiable data are a different, stronger kind of evidence.

The timing also matters. The transfers settled on 6 December, the day after the announcement, and the Galaxy data was published on 6–7 December — within about 48 hours of the plan being announced. That speed is itself part of the story: the largest exchange moved roughly 1.7% of Bitcoin's entire supply into safer address types in a single weekend, while the market was still absorbing the week's quantum warnings.

## What the Move Does Not Fix

It would be a mistake to read this as Bitcoin becoming quantum-proof. Binance itself has been clear about the limits, and the limits are important.

- **The safety lasts only until the coins are spent.** A hashed SegWit address hides the public key while the coins sit still. The moment Binance spends from one of those eight addresses, the public key is revealed on-chain, and the coins in it become exposed again. The migration buys time and reduces the visible target set; it does not change the underlying cryptography.
- **Address changes alone cannot make Bitcoin fully quantum-resistant.** Binance has conceded this point itself, and the reason is straightforward: permanent protection depends on introducing new post-quantum signature algorithms at the protocol level. That is a much bigger job than moving coins between wallets.
- **The protocol-level work is still at the proposal stage.** Nine Bitcoin Core developers, including Matt Corallo, Pieter Wuille, Jonas Nick and Murch, have made post-quantum signatures their top priority, aiming for draft proposals — known as BIP-360 and BIP-361 — by the end of January 2027, according to reports from 3–7 December. Until those proposals exist, are reviewed and are adopted, no Bitcoin address is quantum-proof in the full sense.
- **There is no public evidence that quantum computers can break Bitcoin's signatures today.** Binance has said so explicitly, and the OpenAI–Anthropic joint statement of 5 December said the same about the newly discovered mathematical weaknesses: they do not pose an immediate threat to the public and do not affect the US National Institute of Standards and Technology's post-quantum standards. The migration is a precaution against a future risk, not a response to a demonstrated break.

In other words, Binance moved $15 billion of Bitcoin into the safest address type available today, while being open that the safest address type available today is not a final answer. Both halves of that sentence are true, and both matter.

## The Week That Led Here

The transfer did not happen in a vacuum. It was the last act of the most turbulent week in crypto since 2022, and the sequence explains why an exchange would move that much Bitcoin on a Sunday.

- **2 December:** The US National Security Agency, CISA and the Office of the National Cyber Director advised owners and operators of National Security Systems to immediately accelerate the move to post-quantum cryptography, after frontier AI companies disclosed findings affecting some existing cryptographic systems.
- **3 December:** Bitcoin Core developers named post-quantum signatures a priority, with drafts due by the end of January 2027. Long-dormant Satoshi-era wallets began moving coins to newer addresses — more than 1,200 wallets shifted about $1.2 billion of Bitcoin over three days, according to Kairos Research data compiled for Bloomberg.
- **4 December:** A triple hit from equities — OpenAI falling behind its revenue plan, US employment falling, and Nvidia postponing its quarterly report — helped push Bitcoin to about $41,700 in a flash crash. Coinbase declared a "red code" on post-quantum protection.
- **5 December:** Corporate holders stepped in, Metaplanet decided to sell part of its reserves, and Bitcoin bottomed at about $40,800. In the evening, Anthropic and OpenAI jointly stated that the discovered weaknesses do not pose an immediate threat and do not affect NIST's post-quantum standards. Binance announced its $10 million Post-Quantum Support Program and its cold-wallet migration plan.
- **6 December:** Binance executed the migration, moving 340,525.76 BTC into eight new hashed SegWit addresses. Panic eased, and short covering lifted the price.
- **7 December:** Bitcoin was trading at around $47,500–$48,000 on Monday morning, according to FXStreet and market trackers — up roughly 16% from the weekend low of about $40,850–$40,950, its lowest since January 2024, according to Reuters.

The pattern is worth noting for anyone trying to read the market: the quantum scare was the trigger, but the depth of the fall came from imbalances that had already built up — persistent ETF outflows of about $1.8 billion in the week, record monthly withdrawals of about $6.2 billion in November, and deteriorating confidence. The rebound, in turn, came when the immediate-threat narrative was walked back, not when any technical problem was solved. None of that is a prediction about where the price goes next; it is a description of what moved it last week.

## The Numbers in Rupees

For Indian readers, the figures are easier to grasp in rupees. At about ₹92.92 to the dollar — the rate implied by CoinGecko's global average on 7 December — the numbers look like this:

| Figure | Amount |
|---|---|
| Bitcoin moved by Binance | 340,525.76 BTC |
| Value of the move | About $15 billion |
| Value in rupees | About ₹1.39 lakh crore |
| Share of all Bitcoin | About 1.7% of the 21 million maximum supply |
| Bitcoin price on 7 December morning | About $47,500, or roughly ₹44.1 lakh |
| Weekend low (5–6 December) | About $40,850–$40,950, or roughly ₹38 lakh |
| Quantum-exposed Bitcoin after the move | Below 7 million BTC, down 3.7% in a week |

These are approximate figures — the rupee price moves with both the Bitcoin price and the dollar-rupee rate, and the dollar value of the transfer depends on the price at the moment each batch settled. The scale is the point: a single exchange moved an amount of Bitcoin worth more than the annual budget of several Indian states, in one weekend, between wallets it already controlled.

## What Indian Users Should Do

The short answer is: nothing, unless someone is telling you to do something urgently — in which case, do the opposite of what they say.

- **If you hold crypto on an Indian exchange, there is nothing to migrate.** Your coins sit in the exchange's wallets, not in an address you control. Binance's move concerns its own cold wallets; your exchange's custody decisions are its own, and no genuine exchange will ask you to move your funds to a new address.
- **If you hold your own coins in a modern wallet, you are already in the safer category.** Wallets created in recent years use hashed address types by default, so your public key is hidden until you spend. Moving coins to a brand-new address for "quantum safety" does not add meaningful protection and costs you transaction fees.
- **Treat every "quantum upgrade" message as a scam until proven otherwise.** The week produced a wave of fake "quantum-safe wallet" and "urgent migration" messages on Telegram, X and WhatsApp. The pattern is always the same: urgency, a link or an address to send funds to, and a promise of safety. No genuine exchange, wallet or developer will ever ask you to send funds to a new address or share your recovery phrase. If you receive such a message, report it and ignore it.
- **Watch the protocol proposals, not the price.** The real test of Bitcoin's quantum readiness is whether BIP-360 and BIP-361 arrive by the end of January 2027 and survive peer review. That is a months-long process, and it is the story to follow — not each day's price move.
- **Remember the tax position is unchanged.** Moving coins between your own wallets is not a sale, and Binance's internal transfer is not a market event for Indian tax purposes. For your own holdings, the rules are the same as before: gains from transferring virtual digital assets are taxed at a flat 30% plus a 4% cess, losses cannot be set off against other income, and a 1% TDS applies to most transfers above the threshold. Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing.

## Why This Story Matters Beyond the Numbers

There is a larger point hiding inside the 340,525.76 BTC figure. For most of Bitcoin's history, the quantum threat was treated as a distant, theoretical problem — something to worry about in ten or twenty years. In one week, it became an operational problem that the world's largest exchange answered by moving $15 billion of coins over a weekend, that the US National Security Agency answered with an advisory to accelerate migration, that nine Bitcoin Core developers answered by making post-quantum signatures their top priority, and that Galaxy Research answered by publishing a weekly measurement of how much Bitcoin is exposed.

That is a change in the industry's posture, not just a change in one exchange's wallet layout. The question is no longer whether the quantum problem is real — every major actor now treats it as real. The question is how fast the migration happens, and whether the protocol-level fix arrives before the threat does. Binance's $15 billion move is the clearest evidence yet that the biggest holders have stopped waiting for an answer and started acting on the precautionary principle.

For Indian users, the practical lesson is simpler and more durable than any single headline: keep your coins in reputable custody, ignore urgent migration messages, and follow the developer proposals rather than the panic. The cryptography that protects Bitcoin has not been broken. The industry is moving — in this case, quite literally — to make sure it stays that way.

## Frequently Asked Questions

### Did Binance sell $15 billion of Bitcoin?

No. The 340,525.76 BTC moved between cold wallets that Binance itself controls — from nine older addresses into eight new hashed SegWit addresses — and Binance has said the transfers are internal and do not affect user balances. Galaxy Research, which tracked the transfers, reported that the coins were not sent to a buyer or an exchange, and the transfer settled on 6 December, a day on which Bitcoin's price rose. A sale would look very different: coins would move to exchanges or to a buyer's wallets, and the exchange would not have published the destination addresses in advance.

### What is a hashed SegWit address, and why does it help against quantum computers?

A hashed SegWit address is a modern Bitcoin address type (starting with "bc1q") in which the public key is hidden behind a cryptographic hash until the coins are actually spent. A future quantum computer running Shor's algorithm could, in theory, work backwards from a visible public key to the private key behind it — but it cannot easily do that from a hash alone. So coins sitting in these addresses are much harder to target while they stay put. The protection is partial: the moment the coins are spent, the public key is revealed on-chain, so the safety lasts only until the next transaction. Full protection needs new post-quantum signature schemes built into the Bitcoin protocol itself, which developers are working on.

### Should Indian users move their Bitcoin to a new address because of this?

No. Binance's move is an exchange-level custody decision about its own cold wallets, and Binance has said customers need to take no action. If you hold Bitcoin on an Indian exchange, your coins are held in the exchange's wallets, not in an address you control, so there is nothing for you to migrate. If you hold your own coins in a modern wallet, your address already hides the public key until you spend. Be very careful with any message, email or Telegram post telling you to urgently move your crypto to a "quantum-safe" address or to "upgrade" your wallet — that is exactly the scam pattern already circulating this week, and no genuine exchange or wallet will ever ask you to send funds or share your recovery phrase. Indian tax rules are unchanged: crypto gains are taxed at a flat 30% plus a 4% cess, losses cannot be set off, and most transfers attract 1% TDS. Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing.

## Keep Learning

- [Binance's $10M Post-Quantum Security Program: What It Actually Promises](/blog/binance-10-million-post-quantum-security-india-guide) — the 5 December announcement behind this migration: the funding, the cold-wallet plan and the scam warning.
- [Quantum-Safe Bitcoin Transactions Are Already Happening (PQSB)](/blog/quantum-safe-bitcoin-pqsb-india-guide) — the first quantum-safe Bitcoin transactions mined into real blocks, and why they still need no soft fork.
- [Bitcoin Developers Make Post-Quantum Signatures Their Top Priority](/blog/bitcoin-developers-post-quantum-signatures-india-guide) — the BIP-360 and BIP-361 drafts due by the end of January 2027, and what they would change.
