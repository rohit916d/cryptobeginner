---
title: "What Is a Block Reward? How Miners & Validators Get Paid"
category: "Bitcoin"
excerpt: "Every new block on a blockchain comes with a payment — the block reward. Learn how miners and validators earn it, why it shrinks, and what it means for Indians."
read_time: 9
author: Crypto Beginner Editorial Team
cover_image: "/covers/bitcoin.jpg"
created_at: "2026-12-06T13:22:09+00:00"
faqs:
  - question: "What is a block reward in simple terms?"
    answer: "A block reward is the payment a blockchain gives to the miner or validator who adds a new block of transactions to the chain. It usually has two parts: newly created coins (the subsidy) and the transaction fees from the block. It is the main incentive that keeps people running the network — without it, there would be little reason to spend electricity or lock up coins to secure a blockchain."
  - question: "Do block rewards last forever?"
    answer: "No. On most blockchains the new-coin part of the reward shrinks on a fixed schedule. Bitcoin, for example, halves its reward roughly every four years, and the last new bitcoin will be created around the year 2140. After that, miners will rely on transaction fees alone. Ethereum's Proof of Stake issues new ETH at a much lower, adjustable rate instead of a fixed halving schedule."
  - question: "Does a block reward affect the price of crypto I buy in India?"
    answer: "Not directly. A block reward affects the supply of new coins entering circulation, which can influence supply over time, but the price you see on an Indian exchange is set by buyers and sellers on that exchange. Short-term price moves are driven by demand, sentiment, news and liquidity — not by the block reward itself. Focus on understanding the project and the risks rather than timing a reward schedule."
---

Every time a new block is added to a blockchain, someone gets paid for doing the work. That payment is called a **block reward**, and it is one of the most important ideas in all of crypto. It is the reason miners run expensive machines, validators lock up large sums of money, and public blockchains can run at all without a central company in charge.

If you have ever wondered why people spend real electricity to secure Bitcoin, or why Ethereum pays people to hold coins, the answer is the block reward. This guide explains what it is, who earns it, how it changes over time, and what it means for a beginner in India.

> **Educational content only.** This is not financial advice. Crypto markets are volatile — never invest money you can't afford to lose.

## What Is a Block Reward?

A blockchain is a chain of blocks, and each block is a batch of verified transactions. Before a block can join the chain, somebody has to do the work of checking it and adding it. On a public blockchain, that somebody is not an employee of a company — it is an independent participant, and the network pays them for the job.

The payment has two parts:

1. **The block subsidy** — brand-new coins created out of thin air by the blockchain's own rules and given to whoever added the block. This is new supply entering circulation.
2. **Transaction fees** — small fees paid by the people whose transactions are inside the block. The person adding the block collects these fees as well.

Together, the subsidy and the fees make up the block reward. Think of it like a courier who is paid both a salary from the company (the subsidy) and tips from the customers (the fees).

The block reward matters because it answers a basic question: why would anyone spend money on computers, electricity, or locked-up coins to keep a public blockchain running? Without a reward, there would be no honest participants to verify transactions, and the network would stop.

## Who Earns the Block Reward? Miners and Validators

The answer depends on how the blockchain reaches agreement — its consensus mechanism.

### Proof of Work: miners earn the reward

On Proof of Work blockchains such as Bitcoin, participants called **miners** compete to solve a difficult mathematical puzzle. The first miner to solve it gets to add the next block and collect the block reward. Solving the puzzle takes real computing power and electricity, and the difficulty adjusts automatically so that a new block appears roughly every ten minutes on Bitcoin.

Mining is a competition, not a guaranteed salary. A miner might run machines for days and earn nothing, then win a block and collect the full reward. This is why individual miners usually join mining pools: the pool combines many miners' power, wins blocks more often, and splits the reward among everyone according to their contribution.

### Proof of Stake: validators earn the reward

On Proof of Stake blockchains such as Ethereum, participants called **validators** lock up (stake) a certain amount of coins as a deposit. The network picks a validator at random to propose the next block, and other validators check and approve it. The chosen validator receives the block reward — new coins plus fees — and all validators share in the rewards over time in proportion to their stake.

Staking is less like a race and more like a duty roster. Validators do not burn electricity on puzzles; instead, they risk their staked coins. If a validator cheats or goes offline repeatedly, part of its stake can be taken away through a process called slashing. The reward is the payment for behaving honestly and keeping the chain running.

| | Proof of Work miners | Proof of Stake validators |
| --- | --- | --- |
| What they contribute | Computing power and electricity | Staked coins locked as a deposit |
| How the winner is chosen | First to solve the puzzle | Randomly selected by the network |
| What they risk | Electricity and hardware costs | Their staked coins (slashing) |
| Reward paid in | New coins + transaction fees | New coins + transaction fees |
| Example network | Bitcoin | Ethereum |

## The Two Parts of a Block Reward, Explained

### The block subsidy: new coins from nowhere

The subsidy is the inflation part of a blockchain. When a block is added, the protocol creates a fixed number of new coins and hands them to the block's producer. Nobody had these coins before — the network itself minted them according to its rules.

The subsidy is the main reason a coin's total supply grows over time. Bitcoin started with a 50 BTC subsidy per block in 2009. Every new coin that has ever existed came into the world as part of a block subsidy.

### Transaction fees: the users' contribution

Every crypto transaction includes a small fee paid by the sender. When a block is assembled, the fees from all the transactions inside it go to whoever added the block. On a busy network, these fees can be a large share of the reward; on a quiet network, they are small.

Fees do two jobs at once. They pay the block producer, and they make spam expensive — without fees, anyone could flood the network with worthless transactions for free.

As the subsidy shrinks over the years (more on that below), fees are expected to become the main part of the block reward. That is the long-term design: the network gradually shifts from paying producers with new coins to paying them with user fees.

## Why Block Rewards Shrink Over Time: Bitcoin's Halving

The most famous example of a shrinking reward is Bitcoin's **halving**. Roughly every four years — every 210,000 blocks — Bitcoin's subsidy is cut in half:

| Period | Block subsidy |
| --- | --- |
| 2009–2012 | 50 BTC per block |
| 2012–2016 | 25 BTC per block |
| 2016–2020 | 12.5 BTC per block |
| 2020–2024 | 6.25 BTC per block |
| 2024–2028 | 3.125 BTC per block |

This schedule is written into Bitcoin's code and cannot be changed by any single person or company. The halvings continue until around the year 2140, when the subsidy becomes so small it effectively reaches zero and the total supply stops at 21 million coins.

Other blockchains shrink their rewards in different ways. Ethereum's Proof of Stake does not have halvings; instead, the rate at which new ETH is issued depends on how much ETH is staked, so the reward per validator falls as more people join. Some smaller chains cut rewards gradually every year or month. The principle is the same everywhere: new-coin issuance slows down over time so that the total supply grows more slowly as the network matures.

This is also why the reward matters beyond the miners and validators who receive it. Every new coin created as a subsidy adds to the total supply. A fixed, predictable issuance schedule is one of the features that makes a cryptocurrency's monetary policy transparent — anyone can look up how many coins will exist in ten years, because the schedule is public code.

## What Happens When the Subsidy Runs Out?

A natural question follows: if the subsidy keeps shrinking, will anyone still secure the network in the future?

The honest answer is that the design assumes transaction fees will take over. By the time Bitcoin's subsidy reaches zero, the network is expected to have enough transactions — and therefore enough fees — to pay miners. This is not guaranteed; it is an assumption built into the system, and it is one of the most debated topics in Bitcoin.

Ethereum's model is different. Its issuance never drops to zero; it continues at a low rate as long as people stake. So Ethereum validators will keep receiving new coins alongside fees, just at a much lower rate than Bitcoin's early years.

For a beginner, the practical takeaway is simple: a block reward is not a fixed salary. It is a changing payment that follows the rules of each blockchain, and understanding those rules tells you a lot about how a project thinks about its long-term future.

## Block Rewards vs Staking Rewards: Don't Confuse Them

Beginners often mix up two ideas that sound similar but are different:

- **Block reward** — the payment the network gives to the miner or validator who adds a block. You only earn it if you mine or validate.
- **Staking reward** — the return an ordinary holder earns by delegating or locking coins on a staking platform or exchange. It comes from the same pool of newly issued coins, but you are not adding blocks yourself; you are lending your stake to someone who does.

When an Indian exchange offers you "up to X% staking rewards", it is usually pooling many users' coins, running validators, collecting block rewards, and sharing a portion with you after taking a fee. The percentage you see is an estimate, not a promise — it changes with the number of validators, network conditions, and the platform's own charges. Be careful of any platform that guarantees a fixed return: real staking rewards always vary.

## What Block Rewards Mean for You in India

You probably will never mine a block or run a validator yourself — and that is fine. Most Indian crypto users will only ever interact with block rewards indirectly. Still, understanding them helps you in four practical ways:

1. **Understanding supply.** New coins enter circulation through block rewards. When you read that a coin has "inflation of X%", that number is mostly about the subsidy schedule. A project with very high issuance is adding a lot of new supply, which matters when you evaluate it.
2. **Understanding fees.** When network fees spike, a larger share of the block reward comes from users like you. That is why fees rise during busy periods: more people are competing to get into the next block.
3. **Spotting scams.** Be wary of any scheme that promises you a share of "block rewards" for a small upfront payment, a Telegram group, or a UPI deposit. Real block rewards go to people who mine or validate — they are not handed out by strangers on WhatsApp. Fake mining apps and "cloud mining" schemes are a common trap in India.
4. **Understanding mining claims.** If someone tells you mining is "free money", remember the costs: electricity, hardware, and competition. In India, where electricity is not free and summers are hot, home mining of major coins is rarely profitable for a beginner, and many cloud-mining offers are scams.

Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing. Rewards earned from mining or staking are generally treated as income from virtual digital assets in India, so keep records of any rewards you receive.

## A 5-Minute Block Reward Check

Before you trust any project that talks about its rewards, spend five minutes checking these basics:

| Check | What to look for |
| --- | --- |
| Issuance schedule | Is the reward schedule public and fixed in code? |
| Current subsidy | How many new coins are created per block right now? |
| Fee share | Do fees already make up a meaningful part of the reward? |
| Who can earn it | Do you need special hardware, a minimum stake, or a licence? |
| Promises | Does anyone guarantee you a fixed share of block rewards? If yes, walk away |

If a project cannot answer the first four questions clearly, or if someone is selling you guaranteed block-reward income, that is a warning sign — not an opportunity.

## The Bottom Line

A block reward is the payment that keeps a public blockchain alive: new coins plus transaction fees, given to the miner or validator who adds each new block. It is what turns strangers into a network — instead of trusting a company, the system pays independent participants to do the verifying.

The reward shrinks over time on most chains, fees gradually take over, and the exact schedule is one of the most important facts about any cryptocurrency. For you as a beginner in India, the block reward is not something you need to chase. It is something you need to understand — so that you can read a project's supply honestly, spot fake mining schemes quickly, and know why the network you use keeps running at all.

Next, you could read our guides on [what a hash rate is](/blog/what-is-a-hash-rate-mining-power-explained), [how Bitcoin halving works](/blog/bitcoin-halving-meaning-beginners-india), and [Proof of Work vs Proof of Stake](/blog/proof-of-work-vs-proof-of-stake-india-guide) to build the full picture.

## Keep Learning

- [What Is Block Time? How Fast Crypto Transactions Confirm](/blog/what-is-block-time-india-guide/)
