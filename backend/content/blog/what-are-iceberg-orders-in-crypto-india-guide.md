---
title: "What Are Iceberg Orders? Hidden Large Orders Explained"
category: "Trading"
excerpt: "Iceberg orders hide the true size of a large crypto trade, showing only a small tip. Learn how they work and what Indian beginners should watch for."
read_time: 12
author: Crypto Beginner Editorial Team
cover_image: "/covers/trading-basics.jpg"
created_at: "2026-12-06T21:22:16+00:00"
faqs:
  - question: "Can beginners use iceberg orders on Indian crypto exchanges?"
    answer: "Most Indian exchanges aimed at beginners do not offer iceberg orders — they are usually found on advanced or professional trading platforms, such as the advanced trading interface of a larger exchange. If you are new, a simple limit order is usually enough. Only consider iceberg orders after you understand limit orders, order books and how fees and the 1% TDS apply to your trades."
  - question: "Do iceberg orders make a trade cheaper?"
    answer: "No. Iceberg orders do not change the exchange's trading fee, and in India the 1% TDS still applies on the sale of crypto at the same rate. What an iceberg order can do is reduce the price impact of a large order — the extra cost that comes from your own order moving the market against you. The fees and tax stay the same; only the market-impact cost may be lower."
  - question: "How can I tell if an iceberg order is being used on a market?"
    answer: "You cannot know for certain, because the hidden part of an iceberg order is not shown in the order book. The usual clue is that an order keeps getting refilled at the same price — for example, a sell order of 0.5 BTC appears, fills, and immediately another 0.5 BTC appears at the same price, again and again. This repeated refilling can also come from several small traders, so it is a hint, not proof."
---

Imagine you are at a vegetable market in India and you need to buy 100 kg of onions for your shop. If you announce to the whole market that you need 100 kg right now, every seller will raise their price — they know you are in a hurry and have no choice. But if you quietly buy 10 kg at a time from different sellers, the price stays normal. That is exactly the problem iceberg orders solve in crypto trading.

An iceberg order is a large buy or sell order that is split into many small visible pieces. Only a small part — the tip of the iceberg — is shown in the order book. The rest stays hidden below the surface. As each small piece gets filled, the next piece automatically appears. This way, a trader can buy or sell a large amount of crypto without the market knowing the full size of the order and without pushing the price against them.

This guide explains what iceberg orders are, how they work step by step, why large traders use them, what the risks are, and what you, as a beginner in India, should know before you ever encounter one.

> **Educational content only.** This is not financial advice. Crypto markets are volatile — never invest money you can't afford to lose.

## What Is an Iceberg Order?

An iceberg order is a special type of limit order with a hidden quantity. When you place a normal limit order, the entire amount you want to buy or sell is visible to everyone in the order book. With an iceberg order, you set two amounts: the **total quantity** you want to trade, and the **display quantity** — the small part that is visible at any one time.

For example, suppose a trader wants to sell 10 BTC on an exchange. Instead of placing one sell order for 10 BTC, they place an iceberg order with a total quantity of 10 BTC and a display quantity of 1 BTC. The order book shows only a 1 BTC sell order. When that 1 BTC sells, the next 1 BTC automatically appears. This continues until all 10 BTC are sold.

The name comes from the simple idea that, like a real iceberg, only a small tip is visible above the water while most of the mass is hidden below. In crypto markets, the "water line" is the order book — the public list of buy and sell orders that anyone can see.

Iceberg orders are sometimes called "hidden orders" or "discretionary orders" on some platforms, although the exact name and settings differ from exchange to exchange. Not every exchange offers them, and they are usually available only on advanced or professional trading interfaces, not on the simple buy-and-sell screens most beginners use.

## Why Would Anyone Hide Their Order Size?

To understand why iceberg orders exist, you need to understand how the order book works. The order book is the live list of all buy orders (bids) and sell orders (asks) on an exchange. When you look at it, you can see the price and quantity of every open order. Other traders read this list to judge supply and demand.

Now imagine a large trader — sometimes called a "whale" — wants to sell a big amount of crypto. If they place the whole order in the open, three things happen:

**First, the price moves against them.** A large sell order eats through the buy orders below the current price. If there are not enough buyers at the current price, the trader's later units sell at lower and lower prices. This is called **price impact** or **slippage**. The bigger the order compared to the available liquidity, the worse the average price the trader gets.

**Second, other traders react.** When the market sees a huge sell order appear, many traders assume the seller knows something bad. Some will rush to sell before the price falls, which pushes the price down even more. Others will cancel their buy orders. The large order itself becomes news that moves the market.

**Third, the trader's plan becomes public.** In a transparent market, everyone can see a large order sitting in the book. Competing traders can trade around it, front-run it, or simply wait it out. The large trader loses the advantage of moving quietly.

An iceberg order solves all three problems by keeping the true size hidden. The market sees only a small order, so it does not panic, the price does not move as sharply, and the large trader's full intention stays private.

## How an Iceberg Order Works, Step by Step

Let us walk through a concrete example. A trader wants to buy 5 ETH on an exchange where the current price is around ₹2,50,000 per ETH (prices change constantly — this is only an example to explain the idea, not a real price). Instead of placing one big buy order, they set up an iceberg order:

1. **Total quantity:** 5 ETH
2. **Display quantity:** 0.5 ETH
3. **Limit price:** ₹2,50,000 per ETH

Here is what happens next:

- The order book shows a buy order for 0.5 ETH at ₹2,50,000. The other 4.5 ETH are invisible.
- A seller sells 0.5 ETH into that order. The buyer's first slice is complete.
- The exchange automatically places a new buy order for the next 0.5 ETH at the same price.
- This repeats — 0.5 ETH at a time — until all 5 ETH are bought or the trader cancels the order.

Each time a slice is filled, the exchange replaces it with the next slice. The visible quantity never goes above 0.5 ETH, so other traders see a steady stream of small orders rather than one large one.

There are two common ways exchanges handle the refilled slice:

- **Same position in the queue.** Some exchanges keep the new slice at the same priority position in the order book, so it gets filled before newer orders at the same price.
- **Back of the queue.** Other exchanges send each new slice to the back of the queue, meaning other traders' orders at the same price get filled first.

This difference matters, because going to the back of the queue can make an iceberg order slower to complete. If you ever use one, check how your exchange handles it.

## Iceberg Orders vs Normal Orders: A Quick Comparison

| Feature | Normal Limit Order | Iceberg Order |
|---|---|---|
| Full quantity visible | Yes | No — only the display quantity is visible |
| Price impact on the market | Higher for large orders | Lower, because the size is hidden |
| Who can see your plan | Everyone | Only you (and the exchange) |
| Where it is available | Every exchange | Advanced/professional trading interfaces only |
| Complexity | Simple | Needs extra settings (total + display quantity) |
| Completion speed | As fast as the market allows | Can be slower, if slices go to the back of the queue |
| Best suited for | Small and medium orders | Very large orders relative to the market's liquidity |

For a beginner buying a small amount — say ₹5,000 or ₹10,000 worth of crypto — a normal market or limit order is all you need. An iceberg order only starts to make sense when the order is large enough that showing its full size would move the price noticeably. On a liquid INR pair such as BTC/INR, that usually means amounts far beyond what most beginners trade.

## Why Iceberg Orders Matter to Beginners (Even If You Never Use One)

You may never place an iceberg order yourself, and that is perfectly fine. But understanding them helps you read the market better, because iceberg orders affect what you see on the order book.

**The order book does not show the full picture.** When you look at an order book and see thin buy or sell walls, the real supply or demand may be much larger than it looks. A hidden iceberg order can keep supplying coins at a price long after the visible orders should have run out. This is one reason why a price sometimes fails to break through a level even though the visible orders look small — hidden supply keeps refilling.

**Repeated refills are a clue, not proof.** If you notice the same quantity appearing at the same price over and over — for example, a 0.5 BTC sell order that keeps reappearing after each fill — an iceberg order may be at work. But remember, this pattern can also be produced by many small traders independently, or by a trading bot placing repeated orders. It is a hint to be cautious, not a signal to buy or sell.

**Large traders move quietly for a reason.** Iceberg orders are a reminder that the biggest players in crypto often try not to be seen. When a market looks calm, there may still be large orders working quietly in the background. This is one of the reasons experienced traders warn beginners against reading too much into a single snapshot of the order book.

## The Risks and Limits of Iceberg Orders

Iceberg orders are a useful tool, but they are not magic. They come with real limitations that every beginner should understand.

**They do not remove risk.** An iceberg order hides your size; it does not protect you from the price moving while your order is working. If the market drops sharply while your iceberg buy order is only half filled, the remaining slices may still fill at your limit price — or may never fill at all if the price moves away. The order controls visibility, not direction.

**They can be slow.** Because only a small slice is visible at a time, an iceberg order may take much longer to complete than a single large order. In a fast-moving market, that delay matters. A trader who needs to exit a position quickly — for example, during a sudden crash — may find that an iceberg order is too slow, and the price has moved far by the time the later slices fill.

**They can be detected.** Experienced traders and trading bots watch for the refill pattern described above. Once an iceberg is spotted, other traders may trade against it — for example, by selling into it repeatedly, or by placing orders just ahead of it. The hidden size is a secret that the market is constantly trying to guess.

**They cost the same in fees and tax.** In India, an iceberg order does not change what you pay. The exchange's trading fee applies to every slice that fills, and the 1% TDS applies on the sale of crypto at the same rate as any other order. Splitting a trade into slices does not reduce fees or tax — it only changes how the order appears in the book.

**They are not available everywhere.** Most beginner-friendly Indian exchanges and their simple buy/sell screens do not offer iceberg orders at all. They appear mainly on advanced trading interfaces. If a Telegram group or a "trading guru" tells you to use iceberg orders on a platform that does not offer them, or asks you to pay for an "iceberg bot", treat it as a red flag.

## Iceberg Orders and the Indian Context

For Indian beginners, the practical relevance of iceberg orders is limited but worth knowing.

First, **liquidity on INR pairs is thinner than on global USD pairs**. On a BTC/INR pair, a large order moves the price more than the same order would on a deep global BTC/USDT market. That is why large Indian traders who do use iceberg orders tend to use them on INR pairs — the price impact of showing a big order is higher here.

Second, **the 1% TDS applies to every sale**, whether it is a single order or an iceberg split into twenty slices. Each slice that sells is a sale for tax purposes, and the exchange deducts TDS on it. Keep records of all your trades, including the slices, so your tax filing matches your exchange statements.

Third, **tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing.** The flat 30% tax on crypto gains (plus applicable surcharge and cess) and the 1% TDS on transfers apply regardless of order type. Using an iceberg order does not change your tax treatment.

Finally, **watch out for scams that misuse the term**. Scammers in India have used trading jargon — including iceberg orders, "whale walls" and "hidden liquidity" — to sell paid signal groups, bots and "insider" tips. Real iceberg orders are a standard exchange feature, not a secret money-making trick. Nobody can guarantee profits from spotting or using them, and anyone who promises that is trying to sell you something.

## A Simple 5-Minute Check Before You Trade Any Large Order

If you ever place a larger-than-usual order, run through this quick routine — it captures most of what iceberg orders are for, without needing the feature itself:

1. **Check the order book depth.** Look at how much is available at the best few prices. If your order is bigger than what is visible, expect some price impact.
2. **Consider splitting manually.** You can place several small limit orders yourself instead of one big one. This is the manual version of an iceberg order, and it works on any exchange.
3. **Use a limit order, not a market order.** A market order takes whatever price is available; a limit order sets the worst price you will accept. For larger amounts, the limit order protects you from a bad fill.
4. **Check the fees and the TDS.** Remember the trading fee and the 1% TDS on sales, so the real cost of your trade is clear before you place it.
5. **Never trade on a "hidden order" tip.** If someone claims they can see a hidden iceberg order and tells you to buy or sell based on it, ignore them. Hidden orders are hidden for a reason — no one can reliably read them, and tips like this are a common scam setup.

## The Bottom Line

An iceberg order is a large order that hides most of its size, showing only a small tip in the order book and refilling slice by slice as each part fills. Large traders use it to avoid moving the price against themselves and to keep their plans private. It does not reduce fees or tax, it does not protect against price moves, and it can be slow to complete — but it is one of the standard tools that keep large trades from disrupting the market.

For most beginners in India, the practical lesson is simpler: understand that the order book does not show everything, keep your own orders small and patient, and use limit orders when the amount is large enough to matter. You do not need iceberg orders to trade well — but knowing how they work makes you a smarter reader of the market, and a harder target for the scams that trade on trading jargon.
