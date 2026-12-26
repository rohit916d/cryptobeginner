---
title: "What Are Crypto Payment Gateways? A Guide for India"
category: "Trading"
excerpt: "Crypto payment gateways let merchants accept Bitcoin and USDT at checkout. Learn how they work, what they cost, and what Indian sellers and buyers must know."
read_time: 9
author: Crypto Beginner Editorial Team
cover_image: "/covers/trading-basics.jpg"
created_at: "2026-11-29T21:25:00+00:00"
faqs:
  - question: "Can Indian merchants legally accept crypto payments?"
    answer: "There is no law in India that makes accepting crypto as payment illegal, but crypto is not legal tender either — a merchant cannot be forced to accept it, and the RBI has not authorised any crypto payment system. A merchant that accepts crypto must still report the income and pay tax on it, and converting it to rupees usually happens through a FIU-IND registered exchange. Because the rules are still evolving, any Indian business considering crypto payments should check the latest position with a qualified tax or legal professional before starting."
  - question: "Do I pay tax when I pay a merchant in crypto in India?"
    answer: "Yes, paying with crypto can create a tax event for the buyer. When you transfer crypto to a merchant, Indian tax rules generally treat it as a transfer of a virtual digital asset, which means any gain over your purchase cost is taxed at a flat 30%, plus surcharge and cess, and a 1% TDS may apply on the transfer. The merchant also has income to report. Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing."
  - question: "Is it safe to pay a shop through a crypto payment gateway?"
    answer: "It can be safe if the gateway is genuine and you follow basic checks, but crypto payments are usually final — there is no chargeback like a credit card. Before paying, confirm the shop is real, check that you are on the genuine checkout page and not a lookalike link, verify the wallet address and amount on screen, and keep a screenshot of the payment confirmation. Pay only small test amounts to a new merchant first, and be extra careful with gateways promoted through WhatsApp or Telegram groups, where fake payment pages are common."
---

# What Are Crypto Payment Gateways? A Guide for India

You have seen the button on some international websites: "Pay with Bitcoin" or "Pay with Crypto". Behind that button sits a crypto payment gateway — a service that lets a shop accept digital coins from a customer and, in most cases, receive ordinary money on the other side. For the buyer it feels like any other checkout. For the seller it opens the door to customers who hold crypto and prefer to spend it directly.

In India, the picture is more complicated than the button suggests. Crypto is not legal tender here, the RBI has not authorised a crypto payment system, and paying with Bitcoin can trigger tax for the buyer. That does not make payment gateways irrelevant — Indian freelancers, exporters, and online sellers do encounter them — but it does mean beginners should understand how they work before using one, in either direction.

This guide explains what a crypto payment gateway is, how a payment flows through one, the different types you will come across, what they cost, the risks for buyers and sellers, and the Indian rules that apply.

> **Educational content only.** This is not financial advice. Crypto payments are usually final — there is no chargeback — and prices can move sharply between checkout and settlement. Never pay with money you cannot afford to lose.

## What Is a Crypto Payment Gateway?

A crypto payment gateway is a service that sits between a buyer who wants to pay in crypto and a seller who wants to receive value for a product or service. It handles the parts that are hard for an ordinary shop to do alone: generating a payment address, showing the customer how much crypto to send, watching the blockchain for the payment, confirming it, and then either passing the crypto to the seller or converting it into rupees or a stablecoin first.

Think of the payment gateways you already know. When you pay a shop with UPI, the shop does not build its own connection to every bank — it uses a gateway that takes your payment, checks it, and settles the money into the shop's account. A crypto payment gateway does the same job, but the money moving through it is Bitcoin, USDT, Ethereum, or another supported coin, and the settlement can be in crypto or in fiat currency.

The key difference is what happens to price risk. A shop that prices a product at ₹5,000 does not want to receive crypto that might be worth ₹4,500 by the time it is converted. Most gateways solve this by converting the payment instantly — the buyer sends crypto worth ₹5,000 at the moment of payment, and the gateway settles roughly ₹5,000 (minus its fee) to the merchant. Some merchants choose to keep the crypto instead, accepting the price swings themselves. That choice is the first thing a beginner should understand, because it changes who carries the risk.

## How a Crypto Payment Works, Step by Step

A typical checkout through a crypto payment gateway follows the same five steps, whether the shop is selling a course, a T-shirt, or software:

**1. The buyer chooses crypto at checkout.** Instead of UPI or a card, the buyer selects "Pay with Crypto" and picks a coin — often Bitcoin, Ethereum, or a stablecoin like USDT. The gateway shows the exact amount of that coin, based on the current exchange rate, and a countdown timer, usually 15 to 30 minutes, because crypto prices move constantly.

**2. The gateway generates a payment address.** The gateway creates a fresh wallet address for this one order and shows it as text and as a QR code. The buyer copies the address or scans the code with their own wallet or exchange app.

**3. The buyer sends the payment.** The buyer sends the exact amount to that address. Sending a different amount — even slightly less, because of a network fee the buyer forgot — can cause the payment to be marked as underpaid, and sorting that out can take days.

**4. The gateway watches the blockchain.** Once the transaction appears on the network, the gateway waits for a small number of confirmations — proof that the payment is genuinely recorded and unlikely to be reversed. For Bitcoin this can take minutes; for faster networks it can take seconds.

**5. The gateway settles with the merchant.** The order is marked as paid, and the merchant receives the settlement they chose: the crypto itself, a stablecoin, or fiat currency converted at the gateway's rate, minus the gateway's fee. The merchant ships the product or delivers the service.

From the buyer's side this feels simple. From the merchant's side the gateway has absorbed the hard parts — address management, price conversion, confirmation tracking — and taken a fee for doing so.

## The Main Types of Crypto Payment Gateways

Gateways come in several shapes, and the type matters because it changes how much control and responsibility each side has.

**Hosted checkout pages.** The buyer is sent to a payment page run by the gateway, pays there, and is sent back to the shop. This is the simplest option for a small merchant and the easiest for a buyer to recognise, because the payment page carries the gateway's branding. The trade-off is that the buyer must trust the gateway's page, which is also why scammers build fake copies of well-known hosted checkout pages.

**Plugins and APIs for online stores.** Larger shops connect a gateway directly into their website — through a plugin for platforms like WooCommerce or Shopify, or through the gateway's API. The checkout stays on the shop's own site, which looks more professional, but the shop takes on more setup work and more responsibility for keeping its own site secure.

**Payment links and invoices.** A freelancer or small seller can generate a single payment link or invoice for one job, send it to the client by email or chat, and get paid in crypto. This is the form Indian freelancers are most likely to meet: a client abroad proposes paying in USDT through a payment link instead of a bank transfer. It is simple, but the seller must still handle the tax and conversion steps themselves.

**Point-of-sale (POS) apps.** In countries where crypto payments are common, some shops use a phone or tablet app that shows a QR code at the counter, and the customer scans and pays on the spot. In India this is rare, because crypto is not accepted as a payment method in physical shops in any organised way — a QR code at a counter claiming to be a crypto payment terminal deserves extra suspicion.

**Non-custodial vs custodial gateways.** Some gateways simply route the payment straight to the merchant's own wallet and never hold the funds — these are called non-custodial. Others receive the funds first and then settle them to the merchant — custodial. A non-custodial gateway means the merchant keeps control, but also keeps the responsibility for securing the wallet. A custodial gateway is simpler, but the merchant is trusting the gateway company with the money in between.

## What Crypto Payment Gateways Cost

Nothing in the flow is free, and the costs stack up in ways beginners often miss. The main charges are:

**The gateway fee.** Most gateways charge a percentage of each transaction, commonly around 1% of the payment value, though the exact figure varies by provider, coin, and settlement choice. Some charge a flat monthly fee on top. A merchant accepting ₹1,00,000 a month through a gateway charging 1% pays roughly ₹1,000 in gateway fees — before any other cost.

**The network fee.** Sending crypto on a blockchain costs a network fee, paid to the network's validators or miners. On some networks this is a few rupees; on a busy network it can be much more. The buyer usually pays this, and it is added on top of the purchase price — so a ₹2,000 purchase paid in Bitcoin on a congested network can cost noticeably more than ₹2,000 in total.

**The conversion spread.** When a gateway converts crypto into rupees or a stablecoin, it uses its own exchange rate, which is usually slightly worse than the market rate. That gap — the spread — is a hidden cost. On a large payment it can be bigger than the stated fee, so comparing gateways on their headline fee alone is misleading.

**Settlement delays and minimums.** Some gateways settle daily, some weekly, and some hold a minimum balance before paying out. A small seller may wait days for a modest amount to arrive, and a gateway that only settles in a foreign currency can add bank charges on top.

For a buyer, the honest total cost of a crypto payment is the product price plus the network fee plus any spread the gateway applies. For a merchant, it is the gateway fee plus the spread plus any withdrawal or conversion charge on the way to rupees. Both sides should calculate the full stack before deciding that crypto payment is cheaper than UPI or a card — very often, it is not.

## Crypto Payment Gateways in India: The Reality

This is the part that matters most for Indian readers, because the international marketing around crypto payments does not match the Indian position.

**Crypto is not legal tender in India.** Only the rupee is legal tender. No shop is obliged to accept crypto, and no Indian payment system has been authorised by the RBI for crypto payments. A merchant can choose to accept crypto privately, but that does not make it a recognised payment method.

**The RBI has not licensed crypto payment gateways.** Indian payment aggregators and gateways are regulated, and crypto assets are not part of that regulated payment system. International crypto gateways operate from outside India and are not covered by Indian payment regulation. An Indian merchant using one is dealing with an overseas service, outside the protections Indian payment users are used to.

**Converting to rupees still goes through exchanges.** In practice, an Indian merchant who wants rupees from a crypto payment must route it through a FIU-IND registered Indian exchange — the same kind of exchange used for buying and selling crypto. That adds a step, a fee, and a 1% TDS that can apply on the transfer. The "instant INR settlement" that some international gateways advertise generally does not extend to Indian bank accounts in the same way.

**Tax applies on both sides.** For the buyer, paying with crypto is treated as a transfer of a virtual digital asset, which can create a taxable gain. For the merchant, the value received is income to be reported. Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing.

**No chargeback protection.** UPI and card payments come with dispute mechanisms. A crypto payment, once confirmed on the blockchain, is effectively final. If the product never arrives, the buyer cannot ask the network to reverse the payment — the only remedy is the merchant's goodwill or a legal complaint. This is the single biggest practical difference for Indian buyers, and it is why paying a new or unknown seller in crypto is far riskier than paying by UPI.

**Business use is still early.** Some Indian exporters, SaaS sellers, and freelancers with overseas clients do use crypto payment links, usually in USDT, because cross-border bank transfers can be slow and expensive. But this is a small, informal use case, not a mainstream payment channel — and it sits in a grey area where the business must keep careful records for tax and for FEMA rules on cross-border receipts.

## Risks and Scams to Watch For

Crypto payment gateways attract scams precisely because payments are final and the technology looks unfamiliar. The patterns below target Indian users again and again:

**Fake checkout pages.** A buyer clicks "Pay with Crypto" on a shop, but the page is a copy hosted on a lookalike domain. The payment goes to the scammer's wallet, not the shop's. Always check the website address carefully, and never arrive at a payment page through a link in a WhatsApp message or a Telegram group.

**The changed-address trick.** Malware on a phone or computer can quietly replace a copied wallet address with the attacker's address — the same clipboard-hijacking trick used in other crypto scams. Always compare the first and last characters of the address on screen with the one you pasted, and send a small test payment to a new merchant first.

**Fake gateway support.** After a payment, a "support agent" messages the buyer saying the payment is stuck and asking for the wallet's seed phrase or a "verification fee" to release it. No genuine gateway ever asks for a seed phrase, and no genuine support agent contacts customers on WhatsApp asking for money.

**Merchants who vanish.** A shop that only accepts crypto, has no verifiable address or reviews, and offers prices far below the market is a classic setup. Paying such a seller in crypto means the money is gone the moment the transaction confirms. UPI or cash on delivery would have given the buyer a way back; crypto does not.

**"Accept crypto and earn" schemes.** Some schemes promise shop owners extra income for adding a crypto payment button, or promise buyers cashback for paying in crypto. The button is usually a front for collecting deposits or wallet permissions. A genuine gateway charges a fee — it does not pay you to install it.

For merchants, the mirror-image risks apply: a buyer can send a payment and then claim it never arrived, a gateway can freeze settlement, or a fake gateway can collect the merchant's funds and disappear. A merchant should verify a gateway the same way a buyer verifies a shop — through its real website, its company record, and independent reviews, not through a promoter's message.

## A 5-Minute Check Before You Pay or Accept

Whether you are the buyer or the seller, run through this quick check before any crypto payment:

1. **Is the other party real?** A real website, a real business name, reviews or a track record you can find outside the site itself.
2. **Is the gateway genuine?** Reach the gateway through its official website, not a link someone sent you. Check that the checkout page's address matches the gateway's real domain.
3. **Do the numbers add up?** The amount, the coin, the network fee, and the total. Send a small test amount to a new merchant or a new gateway first.
4. **Have you checked the address?** Compare the wallet address character by character before sending. One wrong character can send the money to a stranger.
5. **Do you have a record?** Screenshot the checkout page, the address, the transaction ID, and the confirmation. If anything goes wrong, these are the only evidence you will have — and you will need them for a complaint or a tax filing.

For sellers, add one more step: know how the money reaches your bank account, what it costs, and how you will report it for tax. If any of those three is unclear, the gateway is not ready for your business.

## The Bottom Line

A crypto payment gateway is a useful piece of plumbing: it lets a shop accept crypto without building blockchain software, and lets a buyer pay with coins they already hold. The technology works, and for cross-border sellers and freelancers it can solve a real problem that bank transfers handle slowly and expensively.

But in India the plumbing runs through unregulated ground. Crypto is not legal tender, no Indian payment licence covers it, conversion to rupees adds cost and a tax trail, and the buyer gives up the chargeback protection that UPI and cards provide. Those facts do not make payment gateways useless — they make them a tool to use with open eyes, in small amounts, with verified counterparties, and with records kept from the first transaction.

If you are a buyer, pay a new merchant in crypto only when you would be comfortable losing that amount. If you are a seller, treat a crypto payment as a foreign-currency receipt with extra steps, not as a rupee sale. And in both cases, remember the simplest test: if the deal only works because the payment is in crypto, and the other party cannot explain why, walk away.

## FAQs

### Is it legal to pay with crypto in India?

Paying with crypto is not itself a criminal offence, but crypto is not legal tender and no Indian payment system is authorised for it. A payment in crypto is treated as a transfer of a virtual digital asset for tax purposes, which can create a 30% tax liability on gains plus a 1% TDS. The merchant must also report the income. Because the framework is still evolving, check the latest rules with a qualified professional before making crypto payments a regular habit.

### What is the difference between a crypto payment gateway and a crypto exchange?

An exchange is a place to buy and sell crypto — you deposit rupees, buy Bitcoin, and hold it in an account. A payment gateway is a checkout service — it takes a customer's crypto payment for a specific order and settles it to the merchant. A merchant often uses both: the gateway to receive the payment and an exchange to convert the crypto into rupees. A buyer usually only meets the gateway, at the moment of payment.

### Which cryptocurrencies can I use to pay a merchant?

It depends on the gateway and the merchant. Most gateways support Bitcoin, Ethereum, and stablecoins like USDT and USDC, and some support a wider list. For the buyer, a stablecoin usually makes more sense than Bitcoin for a purchase, because its value stays close to a fixed amount while the payment is being processed — Bitcoin's price can move during the few minutes a payment takes to confirm. Always check which coins and networks the merchant accepts before sending anything, because sending a coin on the wrong network can lose the payment.
