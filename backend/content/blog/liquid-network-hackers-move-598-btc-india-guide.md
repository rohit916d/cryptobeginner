---
noindex: true
title: "Liquid Network Hackers Move 598.5 BTC After 3 Months"
category: "Security"
excerpt: "Liquid Network's hackers moved 598.5 BTC on 28 November after three months of silence. What happened, and what Indian users should take from it."
read_time: 9
author: Crypto Beginner Editorial Team
cover_image: "/covers/security.jpg"
created_at: "2026-11-29T12:48:00+00:00"
faqs:
  - question: "What is the Liquid Network, and why does it hold Bitcoin?"
    answer: "Liquid is a Bitcoin sidechain — a separate blockchain that runs alongside Bitcoin and is pegged to it. Users lock real Bitcoin on the main chain and receive L-BTC, a token representing that Bitcoin, on Liquid. The idea is faster, more private transactions between exchanges and institutions. The network is run by the Liquid Federation, a group of companies including Blockstream, which built the software. Because Liquid holds real Bitcoin in its reserves to back every L-BTC in circulation, a flaw that lets someone create unbacked L-BTC is, in effect, a way to drain the network's Bitcoin."
  - question: "Why did the hackers move the 598.5 BTC now, and does it mean they are selling?"
    answer: "Nobody outside the hackers knows why they moved the coins on 28 November after nearly three months of silence, and the move by itself does not prove a sale. Galaxy Research, which flagged the transfer, reported that as of 21:53 UTC on 28 November no coins had been sent to an exchange, and about 588.5 BTC remained unspent. The smaller 20 BTC slice was broken into four chunks of about 5 BTC each, and two of those chunks entered Wasabi CoinJoin transactions — a privacy tool that mixes coins from many users — which makes the coins harder to trace. Moving coins and mixing them is consistent with preparing to cash out, but it is also consistent with simply reorganising the stash, so the honest answer is that the intention is unconfirmed."
  - question: "I use Indian crypto exchanges. Does the Liquid Network hack affect me?"
    answer: "Probably not directly — Liquid is an infrastructure network used mainly by exchanges and institutions, and Indian retail users do not normally hold L-BTC. The lesson is indirect but important. The attack shows that even well-known, professionally run crypto infrastructure can contain a software flaw that drains nearly all of its reserves in hours, and that recovery is slow and partial: only about 85% of the stolen Bitcoin came back, and the rest has now moved again after three months. For an Indian user, the practical takeaway is the same one this site repeats after every hack: keep only trading funds on an exchange, keep long-term holdings in a wallet you control, and never assume any platform is too established to fail."
---

## Liquid Network Hackers Move 598.5 BTC After Three Months of Silence

The hackers behind September's Liquid Network exploit moved their remaining 598.5 BTC on 28 November 2026, breaking nearly three months of on-chain silence. The transfer, worth about $35.53 million at the Bitcoin price at the time, was first flagged by Galaxy Research and reported the same day by Bitcoin.com News, with follow-up coverage on 29 November from TradingView, Coinotag, KuCoin, PrimeXBT and Binance Square. The coins were split between two fresh addresses, and part of the smaller slice was then run through a CoinJoin privacy mixer — the first visible activity from these funds since the attack in September. This guide explains what happened in September, what happened on 28 November, what is still unknown, and what Indian users should take from it.

> **Educational content only.** This is not financial advice. Crypto markets are volatile — never invest money you can't afford to lose. This guide explains a published security incident and on-chain movements reported by independent researchers; it does not recommend buying, selling or holding any asset, and every claim in this article is attributed to the researchers and news reports cited.

## What Happened on 28 November

The facts of the 28 November movement are consistent across every report, and they can be checked on the public Bitcoin blockchain. The table below summarises them.

| Detail | What the reports say |
|---|---|
| Date of movement | Saturday, 28 November 2026 |
| Amount moved | 598.5 BTC, the entire remaining balance from the September exploit |
| Value at the time | About $35.53 million, at $59,362 per Bitcoin |
| Bitcoin block | 977956, mined by Antpool |
| Destination 1 | 20 BTC (about $1.19 million) to a new Taproot address |
| Destination 2 | 578.5 BTC (about $34.34 million) to a second new address |
| Silence before the move | Nearly three months — no material activity since September |
| Same amount in September | About $47.9 million — a paper loss of roughly $12.4 million from the Bitcoin price fall |
| Follow-up activity | The 20 BTC was split into four chunks of about 5 BTC each; two chunks entered Wasabi CoinJoin transactions |
| Sent to an exchange? | No — Galaxy Research reported no exchange deposits as of 21:53 UTC on 28 November |
| Amount still unspent | About 588.5 BTC as of 21:53 UTC on 28 November |
| Message from the hackers | None — the transaction carried no message |

The most important row is the one about exchanges. A transfer to an exchange is usually the step before a sale, because exchanges are where stolen coins are converted into other assets or cash. Galaxy Research reported that, as of late on 28 November, no coins had gone to an exchange. That does not mean they never will — but it does mean the movement, on its own, is not evidence of a sale. It is evidence that the holders are active again after three months, and that they are taking steps to make the coins harder to follow.

The second thing to notice is the CoinJoin step. Wasabi CoinJoin is a privacy tool that mixes a user's coins with coins from many other users in a single transaction, so that the link between the coins going in and the coins coming out is broken. The hackers split their 20 BTC into four chunks of about 5 BTC each in three transactions less than two hours after the main move, and Galaxy traced two of those chunks entering CoinJoin transactions at 19:44 UTC and 20:35 UTC. Galaxy could confirm the coins went into the CoinJoins, but could not determine which outputs they came out of — which is exactly what the tool is designed to do. The larger 578.5 BTC slice, by contrast, was still sitting untouched at its new address when Galaxy last checked.

## The September Attack: How 598.5 BTC Came to Be Stolen

To understand why this movement matters, you have to go back to 6 September 2026. On that day, Blockstream's Liquid Network — a Bitcoin sidechain — was attacked through a vulnerability in its Elements software. According to the Liquid Network's own security-incident assessment, the flaw was in the rangeproof-verification-cache, a piece of code that checks whether a transaction's amounts are valid. The attacker used it to create about 4,000 L-BTC — Liquid's Bitcoin-backed token — without depositing the matching Bitcoin. Those unbacked tokens were then swapped for real Bitcoin through SideSwap, draining about 3,996 BTC from the Liquid federation's reserves. The reports put the total at roughly $320 million at the time, or about 95% of the network's Bitcoin reserves.

What happened next was unusual, and it is the reason the story has stayed alive for three months. On 7 September, less than a day after the attack, the hackers sent 3,400 BTC — roughly 85% of what they had taken — back to the Liquid federation. The remaining 598.5 BTC stayed at a single address, where it sat untouched through at least 6 October and, in fact, through 28 November. The attackers have described themselves as whitehat hackers — security researchers who expose a flaw rather than simply stealing — and there were bounty talks with Blockstream that, according to the reports, collapsed. Whether the return of 85% was a good-faith gesture, a negotiation tactic, or something else entirely has never been publicly settled, and this guide does not present any of those readings as fact.

In November, the Liquid Federation said its reserves had been restored to 1:1 backing, with Blockstream providing about 600 BTC to replenish them. That means the network itself is whole again from a user's point of view — every L-BTC in circulation is backed by real Bitcoin once more. But the replenishment came from Blockstream's own pocket, not from recovering the stolen coins. The remaining 598.5 BTC was still missing, and it was still missing until Saturday, when it moved.

## What CoinJoin Is, and Why the Hackers Used It

The CoinJoin step is the part of this story that most needs explaining, because it is where a simple transfer turns into an attempt to disappear.

A CoinJoin is a privacy technique for Bitcoin. Several users combine their coins into one large transaction, with many inputs and many outputs, so that an outside observer cannot tell which input belongs to which output. Wasabi Wallet is one of the best-known tools that offers it. For an ordinary user, CoinJoin is a legitimate privacy tool — Bitcoin's blockchain is public, and anyone can see every transaction, so some users mix their coins to stop strangers from tracking their spending. For a hacker holding stolen coins, the same tool serves a different purpose: it breaks the chain of evidence that investigators use to follow the money from the theft to the cash-out.

Galaxy Research's head of research, Alex Thorn, reported the CoinJoin activity on 29 November, and it is the detail that turns this from a routine wallet movement into a story about laundering. Two chunks of about 5 BTC each entered CoinJoins within hours of the main transfer. Ten BTC is a small fraction of the 598.5 BTC moved — about $594,000 at the price at the time — but the pattern is what investigators watch for. If the larger 578.5 BTC slice follows the same path in small chunks, the coins will become progressively harder to trace, and any exchange that later receives them will have a harder time knowing where they came from.

There is an honest limit to what can be said here. CoinJoin does not make coins untraceable in an absolute sense — researchers, exchanges and law enforcement have tools that can sometimes follow coins through mixers, and the 578.5 BTC sitting at a known address is, for now, fully visible. What CoinJoin does is raise the cost and difficulty of tracing, and it signals intent: someone who plans to return the coins does not usually run them through a privacy mixer first.

## How This Fits the Pattern of Stolen-Crypto Tracing

This is not the first time this site has covered stolen crypto moving after a long silence, and the pattern is worth naming. When a large theft happens, the stolen coins usually sit untouched for weeks or months while the attackers wait for attention to fade and for investigators to move on to the next incident. Then the coins start moving — first in a single large transfer to fresh addresses, then in smaller pieces, then through mixers or cross-chain bridges, and finally toward an exchange or a swap service where they can be converted. The Binance hack tracing covered on this site in October followed a similar arc, with stolen SOL routed through THORChain and converted step by step into other assets.

The Liquid case follows the first two steps of that pattern and has not yet reached the later ones. The coins have moved to fresh addresses and a small part has been mixed. They have not been sent to an exchange, and they have not been converted. That is why Galaxy Research is continuing to trace the coins as they move, and why the story is likely to develop further — either the 578.5 BTC starts moving in the same way, or it sits again for another long stretch.

One number puts the scale in perspective. In September, the same 598.5 BTC was worth about $47.9 million. On 28 November it was worth about $35.53 million — a paper loss of roughly $12.4 million, caused entirely by Bitcoin's fall from September's levels to about $59,362. The hackers lost more than a third of the dollar value of their haul simply by waiting. That is a reminder that stolen crypto is not a stable store of value for the people holding it either, and that the long silences have a cost.

## What Is Still Unknown

Four questions remain open, and any honest account of this story has to list them.

**Why now?** Nothing in the public record explains why the hackers chose 28 November to move the coins after nearly three months. It could be that bounty negotiations finally ended, that they judged attention had faded enough, or that something entirely unrelated prompted the move. The transaction carried no message, and the hackers have not spoken publicly about it.

**Will the coins be returned?** Galaxy noted that it is unclear whether the hackers plan to return the remaining coins. The 85% return in September shows they were willing to give most of it back once. The CoinJoin activity points the other way. Both facts are on the record, and they point in opposite directions.

**Will the rest be mixed?** Only 10 BTC of the 20 BTC slice has been confirmed entering CoinJoins so far, and the 578.5 BTC slice has not moved at all since arriving at its new address. Whether the larger slice follows the same path is the single most important thing to watch next.

**Who are the hackers?** The perpetrators remain unidentified. The self-described whitehat framing has never been verified by any independent party, and the collapsed bounty talks mean there is no agreed account of who they are or what they wanted. Until someone is identified or the coins are returned, the attribution question stays open.

## What This Means for Indian Crypto Users

The direct effect on an Indian user today is small. Liquid is infrastructure used mainly by exchanges and institutions, and Indian retail users do not normally hold L-BTC or use the Liquid Network. Nobody's Indian exchange balance changed because these coins moved. But the story carries three lessons that apply directly to how Indian users should think about crypto safety.

**First, even established infrastructure can fail badly.** Blockstream is one of the most respected names in Bitcoin development, and the Liquid Network is a professionally run system with a federation of companies behind it. A single software flaw still drained about 95% of its Bitcoin reserves in hours. The September attack is a reminder that "well-known" and "safe" are not the same thing, and that no platform — however reputable — deserves blind trust. This is the same lesson as the Binance hack in October and the exchange outages Indian users faced in November: the system you rely on can break, and it can break suddenly.

**Second, recovery is slow, partial, and paid for by someone.** The Liquid Federation's reserves are whole again only because Blockstream put in about 600 BTC of its own. The 85% return in September was voluntary, not compelled. The remaining 598.5 BTC is now moving again, in the opposite direction from a return. For Indian users, the parallel is the protection question: India has no equivalent of a user-protection fund in its own framework. Indian exchanges operate under FIU-IND registration, which is an anti-money-laundering framework, not a guarantee that an exchange will cover your losses after a hack. If an Indian exchange were hit the way Liquid was, users would be relying on the exchange's own resources and goodwill — not on any statutory safety net.

**Third, the boring safety habits are the ones that work.** No Indian user can fix a sidechain's software, and no Indian user can trace 598.5 BTC through a CoinJoin. What an Indian user can do is the same checklist this site repeats after every hack: keep only trading funds on an exchange, keep long-term holdings in a wallet you control, keep your seed phrase offline and never share it, and enable every security feature the exchange offers. The users who lost least in the September Liquid attack were not the ones who predicted it — they were the ones whose coins were not sitting in the affected system in the first place.

Indian crypto tax rules are unchanged by anything that happened on the Liquid Network: gains from transferring crypto assets are taxed at a flat 30%, with 1% TDS on transfers, and losses cannot be set off. Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing.

## What Happens Next

Three things are worth watching in the coming days.

1. **The 578.5 BTC slice.** It is the bulk of the money, and it is still sitting at its new address. If it starts moving in small chunks toward mixers or bridges, the laundering pattern is confirmed. If it sits, the story pauses again.
2. **The CoinJoin trail.** Galaxy Research is tracing the mixed coins as they move. If the mixed outputs can be followed to an exchange, that would be the first sign of a cash-out attempt — and the first point where an exchange could freeze the funds.
3. **Any statement from Blockstream or the Liquid Federation.** The federation has said nothing publicly about the 28 November movement yet. A statement — whether it is a renewed appeal for the return of the funds, a comment on the CoinJoin activity, or silence — will tell users something about how the network's operators view the situation.

## Keep Learning

- [What Are Sidechains? How They Work and Why They Matter](/blog/what-are-sidechains-india-guide) — the basics first: what a sidechain is, how the Bitcoin peg works, and why networks like Liquid exist.
- [How Stolen Crypto Is Traced: Inside Blockchain Forensics](/blog/how-stolen-crypto-traced-india-guide) — how researchers follow stolen coins across addresses, mixers and bridges, and where the trail usually goes cold.
- [What Is Self-Custody? Why Holding Your Own Keys Matters](/blog/what-is-self-custody-india-guide) — the practical lesson from every hack on this site: how to keep long-term holdings in a wallet you control.

## The Bottom Line

On 28 November 2026, the hackers behind September's Liquid Network exploit moved their remaining 598.5 BTC — worth about $35.53 million — after nearly three months of silence, splitting it between two fresh addresses in Bitcoin block 977956. The smaller 20 BTC slice was broken into four chunks of about 5 BTC each, and two of those chunks were run through Wasabi CoinJoin transactions, the first confirmed step toward making the coins harder to trace. The larger 578.5 BTC slice is still sitting untouched, no coins have reached an exchange, and the hackers have not explained themselves. The September attack drained about 95% of Liquid's Bitcoin reserves through a flaw in the Elements software; about 85% came back within a day, Blockstream replenished the rest, and the network's reserves are whole again — but the missing 598.5 BTC is now moving, and the question is whether it is moving toward a return or toward a cash-out. For Indian users, the story is a reminder, not a direct threat: established systems can fail, recovery is never guaranteed, and the habits that protect you — self-custody for long-term holdings, minimal funds on exchanges, and a seed phrase nobody else ever sees — are the same after every hack, because they are the only part of the story you actually control.
