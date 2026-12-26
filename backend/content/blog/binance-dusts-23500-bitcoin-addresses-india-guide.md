---
noindex: true
title: "Binance Dusts 23,500 Bitcoin Addresses With Court Order"
category: "Regulation"
excerpt: "Binance's lawyers served a $6.5B court order by sending tiny Bitcoin payments to 23,500 wallets. How on-chain service works and what Indian users should know."
read_time: 10
author: Crypto Beginner Editorial Team
cover_image: "/covers/regulation.jpg"
created_at: "2026-12-02T00:50:00+00:00"
faqs:
  - question: "What did Binance's lawyers actually do on 1 December 2026?"
    answer: "According to The Block and Bitcoin.com, lawyers acting for Binance sent tiny amounts of bitcoin — known as dust — to about 23,500 wallet addresses believed to hold cryptocurrency stolen in the 29 October 2026 Binance breach. Each payment carried an OP_RETURN message linking to roughly 160 pages of court documents from the Abu Dhabi Global Market Courts, including a worldwide freezing injunction covering up to $6.5 billion. The bulk of the notices arrived in 12 transactions inside Bitcoin block 978284, mined at about 5:43 a.m. UTC on 1 December. The method was used because the defendants are unknown — a wallet address is the only contact point the court has for them."
  - question: "Does receiving one of these dust payments mean my Bitcoin is frozen or that I did something wrong?"
    answer: "No — the notices were sent only to addresses the lawyers believe hold stolen assets, and the order targets the unidentified perpetrators of the October breach, not ordinary users. If you ever receive a tiny unexplained payment with a message attached, do not click any link in it and do not send funds anywhere in response. Check the transaction on a block explorer, and if you use an exchange, ask its support team whether your account is affected. Scammers have already shown they imitate official communications, so a genuine court notice arriving on-chain is also a new template for fraud. For most Indian users, the practical effect is nil — but it is a reminder to keep records of where your crypto came from."
  - question: "Has Binance recovered the stolen crypto now?"
    answer: "No. The $6.5 billion figure is the ceiling the freezing injunction covers, not money already recovered, and Binance has not disclosed how much has actually been returned under the court orders. Separately, Binance said about $2.85 billion had been frozen or intercepted by mid-November, and the US Department of Justice has said it obtained court authorisation to seize or restrain more than $1.2 billion. Recovery is a slow process of tracing funds across wallets, exchanges and blockchains, and the on-chain service of the order is a tool for that process — a way to put every holder of flagged funds on notice — not the result of it."
---

## Binance Dusts 23,500 Bitcoin Addresses With Court Order

On 1 December 2026, the Bitcoin blockchain did something it had never done at this scale: it delivered a court order. Lawyers acting for Binance sent tiny amounts of bitcoin to roughly 23,500 wallet addresses believed to hold cryptocurrency stolen in the exchange's record-breaking October breach, each payment carrying a legal notice that pointed to about 160 pages of documents from the Abu Dhabi Global Market Courts. The burst of transactions was so large that a single Bitcoin block set the second-highest output count in the network's history. This guide explains what happened, how on-chain legal service works, what the numbers do and do not mean, and what Indian users should take away from it.

> **Educational content only.** This is not financial advice. Crypto markets are volatile — never invest money you can't afford to lose. This guide explains a court order and a recovery effort; it does not recommend buying, selling or holding any asset. The facts here are attributed to the outlets that reported the event on 1 December 2026.

## What Happened on 1 December

The sequence, as reported on 1 December by The Block, Bitcoin.com, Coinotag, TML and others, is unusually well documented, because the evidence sits in public on the blockchain itself:

- **Lawyers for Binance sent dust payments to about 23,500 Bitcoin addresses.** The transactions were attributed to US law firm Gibson Dunn, which represents Nest Clearing and Custody Limited, Binance's Abu Dhabi-based custodian, in the recovery proceedings. Each targeted address received a nominal quantity of bitcoin — a technique commonly called dusting — alongside an OP_RETURN output containing a link to the court documents.
- **The notices were written in English, Chinese and Korean.** The three languages reflect the suspected origin of the attackers: the FBI has attributed the October breach to TraderTraitor, a North Korea-linked group, and the notices were aimed at whoever controls the flagged wallets, wherever they are.
- **The bulk arrived in a single Bitcoin block.** After an initial test involving 20 addresses, the main delivery came through 12 transactions included in Bitcoin block 978284, mined by F2Pool at approximately 5:43 a.m. UTC on 1 December. The block contained only about 450 transactions, yet it recorded the second-highest number of transaction outputs in Bitcoin's history, because each dusting transaction fanned out to thousands of addresses at once. The anomaly is what drew attention: Bitcoin developer Mononaut spotted the transactions first, noting on X that Gibson Dunn had "just dusted ~23.5k Bitcoin addresses with some kind of legal injunction from an Abu Dhabi court".
- **The targeted addresses held about 21,543 BTC.** Galaxy's head of research, Alex Thorn, counted roughly 23,444 targeted addresses holding 21,543 bitcoin, worth roughly $1.36 billion at current prices. About 85% of those coins sat in just 19 addresses that the FBI had previously flagged as direct destinations for funds stolen from Binance's hot wallets. Much of the remaining share came from the attackers swapping stolen ether and other tokens into bitcoin using THORChain, the cross-chain protocol — so the dusting maps the laundering trail as well as the original theft wallets.
- **The law firm has not publicly confirmed the method.** As of early on 1 December, Gibson Dunn had not independently confirmed that it executed the transactions, although the transactions themselves and their embedded references to the court documents were publicly observable on-chain. The Block also reported that a separate court hearing was held on 1 December to set a deadline for the recipients to return the stolen assets, and to consider continuing the proprietary injunction.

The story also registered in India. Google Trends India showed "Binance" sitting at a near-zero baseline of 0–2 for most of 1 December, then spiking sharply overnight to 100 — the peak of its 24-hour range — at 4:26 a.m. IST on 2 December, while "Bitcoin" peaked at 100 an hour earlier, at 3:30 a.m. IST. The top rising queries for Binance in India over the same period were "usdc to inr binance" and "buy bitcoin in india binance", both marked as breakouts. The spike was brief — both terms fell back sharply by about 6 a.m. IST — but the pattern, a flat baseline followed by a sudden overnight peak, is what a genuine news-driven breakout looks like.

## What Is Dusting, and What Is OP_RETURN?

For readers who have never encountered these terms, the mechanics are worth explaining, because the word "dusting" usually appears in a very different context.

A **dust** payment is a tiny amount of cryptocurrency — so small that it is worth less than the fee required to spend it. In Bitcoin, dust is typically a few hundred satoshis, worth a fraction of a rupee. Sending dust is normally pointless as a payment, which is exactly why it is useful as a messenger: the value is not the point; the message attached to it is.

That message travels in an **OP_RETURN** output. OP_RETURN is a feature of Bitcoin transactions that lets the sender embed a small piece of arbitrary data — up to 80 bytes — in a transaction. The data is stored permanently on the blockchain, visible to anyone who reads the transaction, and it cannot be spent. It is commonly used for timestamps, proofs of existence and similar records. In this case, the OP_RETURN data contained a link to roughly 160 pages of court documents hosted on Binance's servers, so that anyone examining the transaction could find the full legal text behind the notice.

This is the opposite of the more familiar **dusting attack**, in which an attacker sends tiny amounts of crypto to many wallets to track their owners' activity and de-anonymise them. A dusting attack is a privacy threat: the attacker watches where the dust moves next and links wallets together. Here the dust is not trying to track anyone — the recipients are already identified, and the payment is a delivery mechanism for a legal document. The technique is the same; the purpose is reversed. Our general guide to dusting attacks explains the malicious version in detail, and it is linked at the end of this post.

## Why Serve a Court Order Through the Blockchain?

The reason is simple: there is nobody to hand the papers to. The defendants in this case are "persons unknown" — the unidentified perpetrators of the 29 October breach. There is no office to visit, no person to serve, no company to email. But there are visible wallet addresses, and whoever controls the private key for an address will see the notice when they next interact with the wallet.

That is why the Abu Dhabi Global Market Courts allowed this form of service. The orders in question — a worldwide freezing injunction covering up to $6.5 billion and a separate proprietary injunction and delivery-up order — were granted on 18 November 2026 by Justice William Stone, on an application filed by Nest Clearing and Custody Limited on 14 November. Paragraph 24 of the sealed order authorised electronic delivery, including service through zero-value blockchain transactions, and the judge also permitted service by email and messaging accounts tied to the unidentified respondents. The documents served before 4 p.m. Gulf Standard Time count as delivered that day.

Serving the order on-chain does three things that conventional service cannot. First, it reaches the only contact point that exists for an unknown defendant. Second, it creates a public, verifiable record that the notice was given — the transaction is permanently recorded on the blockchain, so if the case returns to court and the question arises whether the defendants were told, the answer is provable. Third, it puts third parties on notice: the order's warning reaches past the thieves themselves, because paragraph 19 states that it is a contempt of court for any person knowingly to assist in or permit a breach of the order. A miner or an exchange that later helps move the flagged coins cannot claim the order never reached it.

There is a precedent. The same technique was used in a New York case in which a plaintiff sent nominal amounts of bitcoin to thousands of dormant addresses — including addresses attributed to Satoshi Nakamoto — to serve a claim about supposedly lost funds. The Binance dusting is far larger, and it is the first time a court order of this size has been delivered to so many addresses at once.

## Block 978284: A Record in Bitcoin's History

The scale of the delivery is what made it newsworthy beyond the legal world. Bitcoin block 978284, mined by F2Pool at about 5:43 a.m. UTC on 1 December, held only around 450 transactions — an ordinary count — yet recorded the second-highest number of transaction outputs in Bitcoin's history. A single transaction can have many outputs, and each dusting transaction paid thousands of addresses at once, so a handful of transactions produced tens of thousands of outputs.

That detail matters because it shows how the recovery effort is being run: not as a quiet legal filing, but as a public, on-chain event that anyone can verify. The addresses, the amounts, the messages and the block are all visible on any block explorer. The transparency cuts both ways — the attackers can see the notices too — but for a court that needs to prove service on unknown defendants, a permanent public record is the point.

## What the $6.5 Billion Figure Does and Does Not Mean

Every outlet that reported the dusting made the same point, and it is worth repeating: the $6.5 billion is a ceiling, not a recovery tally. It is the amount the worldwide freezing injunction covers — roughly 102.5% of the approximately $6.34 billion in assets Binance says the October breach affected — not an amount anyone has counted, frozen or returned.

The recovery figures that have actually been reported are smaller and separate. Binance said about $2.85 billion had been frozen or intercepted by mid-November. The US Department of Justice has said it obtained court authorisation to seize or restrain more than $1.2 billion in assets stolen from Binance. Those figures sit inside larger totals that combine official and private-sector efforts, and they cannot simply be added together.

The dusting also clarifies where the money currently sits. About 85% of the 21,543 BTC in the targeted addresses is concentrated in just 19 wallets the FBI flagged as direct destinations for the stolen funds — roughly $1.36 billion at current prices. The rest is spread across thousands of addresses, much of it the product of the laundering route this site has covered in earlier posts: stolen Solana converted into USDC, bridged, swapped into Ethereum and then into Bitcoin through THORChain, and scattered across new wallets. The dusting maps that trail as well as the original theft wallets, because each notice lands where the money actually rests today.

## How This Differs From the Freezing Order Post of 19 November

Readers who follow this story may remember that this site published a guide on 19 November 2026 about the $6.5 billion ADGM freezing order itself. That post covered the grant of the order: the injunction, the roughly 26,000-address "living list" of wallets believed to hold stolen assets, the fact that the figure is a ceiling rather than a recovery tally, and the unusual detail that the orders *could* be served through the blockchain.

This post covers something different: the *execution* of that service on 1 December. The November post described blockchain service as a permitted mechanism in principle; it contained no account of the actual dusting, because it had not happened yet. The December event is the mechanism being used for the first time at this scale — about 23,500 addresses, 12 transactions, one record-setting block, notices in three languages, and a same-day court hearing on a deadline for the return of the assets. The order is the same; the news is that it has now been delivered, on-chain, to the wallets themselves.

## What This Means for Indian Users

For most Indian users, the direct effect is nil. The notices were sent to addresses believed to hold stolen assets, and the order targets the perpetrators of the October breach, not ordinary account holders. Binance has said all user assets affected by the incident were fully replenished, with the exchange absorbing the loss. If you use Binance, this event does not change your balance, your account status or your tax position.

The indirect lessons are more useful, and they apply to every Indian crypto user:

**Tainted addresses are now a practical risk, not a theory.** Exchanges and stablecoin issuers screen deposits against lists like the ADGM "living list" of about 26,000 addresses. If you receive crypto from an unknown source — a random airdrop, a stranger's payment, a peer-to-peer trade with someone you do not know — and that crypto traces back to a flagged wallet, your deposit can be frozen while the exchange investigates. This is one more reason to buy only through reputable, FIU-IND-registered platforms, and to keep records of every purchase: the exchange, the date, the amount in rupees, and the transaction hash.

**A dust payment with a message is a new template for fraud.** The genuine innovation here — a court order arriving as a tiny on-chain payment — will be imitated. Scammers have already shown they will copy official communications, and a fake "court order" dust payment with a link to a phishing site is an obvious next step. If you ever receive an unexpected dust payment with a message attached, do not click any link in it, do not send funds anywhere in response, and do not assume it is genuine because it arrived on-chain. Verify through your exchange's official support channel or the court itself. A real court will never ask you to send crypto to "release" frozen funds or pay a fee to avoid arrest.

**Your tax position is unchanged.** The freezing order, the dusting and the recovery effort do not change how Indian tax rules treat your crypto activity. Gains on virtual digital assets are taxed at 30%, with 1% TDS on covered transfers. Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing.

**Keep your own records.** The recovery effort is, at its core, a tracing exercise: following money from wallet to wallet across blockchains. Your own defence against being caught in someone else's tracing is a paper trail. Keep screenshots or exports of your exchange statements, note the source of every deposit, and keep your transaction history. If an exchange ever asks where your funds came from, a clear answer resolves the question in minutes; no answer can take weeks.

## What to Watch Next

Three things are worth watching from here. First, the outcome of the 1 December hearing on a deadline for the return of the stolen assets, and whether the proprietary injunction is continued — The Block reported that the hearing was held on 1 December, but its outcome had not been reported at the time of writing. Second, whether any of the flagged funds actually move or are surrendered in response to the notices; the dusting proves the order was delivered, but delivery is not recovery, and the attackers have so far shown no sign of cooperating. Third, whether other courts and exchanges adopt on-chain service as a standard tool: if this becomes routine, the "living list" model — a continuously updated register of flagged addresses shared across the industry — becomes the practical backbone of crypto asset recovery, and Indian exchanges will have to screen against it as a matter of course.

## The Bigger Picture

The 1 December dusting is a small event in one sense — a few thousand tiny payments, worth almost nothing individually — and a significant one in another. It is the first time the legal system has used the Bitcoin blockchain itself to speak to thousands of unknown defendants at once, in three languages, with a permanent public record of having done so. The blockchain was built to move value without intermediaries; it turns out it can also carry a court order to the one address a thief cannot hide: their own wallet.

For Indian users, the lesson is the same one this story has carried since October: the crypto world now has courts, injunctions, living lists and on-chain service, and the gap between "on-chain" and "off-chain" is closing. The safest response is boring and unchanged — use registered platforms, keep records, verify before you click, and treat every unexpected message, however official it looks, as guilty until proven innocent.

## Keep Learning

- [Binance $6.5B Freezing Order: What It Means for India](/blog/binance-6-5-billion-freezing-order-india-guide) — the November guide to the ADGM injunction itself, the 26,000-address living list, and why $6.5 billion is a ceiling, not a recovery tally.
- [What Is a Dusting Attack? A Beginner's Guide for India](/blog/what-is-a-dusting-attack-india-guide) — the malicious version of the same technique: how attackers use tiny payments to track wallets, and how to protect your privacy.
- [How Stolen Crypto Is Traced: The Binance Case Explained](/blog/how-stolen-crypto-traced-india-guide) — how investigators follow stolen funds across wallets, bridges and blockchains, and why the laundering trail matters for recovery.
