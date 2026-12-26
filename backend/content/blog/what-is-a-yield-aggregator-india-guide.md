---
title: "What Is a Yield Aggregator? Auto-Compounding DeFi Explained"
category: "DeFi"
excerpt: "A yield aggregator automatically reinvests your DeFi rewards to compound returns. Learn how vaults work, what can go wrong, and the India tax angle."
read_time: 8
author: Crypto Beginner Editorial Team
cover_image: "/covers/defi.jpg"
created_at: "2026-12-03T21:22:20+00:00"
faqs:
  - question: "Is a yield aggregator the same as yield farming?"
    answer: "No. Yield farming is the activity of earning rewards by providing liquidity or lending in DeFi. A yield aggregator is a tool that does that farming for you — it deposits your funds into a farming strategy and automatically reinvests the rewards, so the compounding happens without you claiming and redepositing manually. Think of farming as the work and the aggregator as the helper that does the repetitive part."
  - question: "Can I lose money using a yield aggregator?"
    answer: "Yes. The value of your deposit can fall if the tokens involved drop in price, if the underlying farm is exploited, or if a smart-contract bug drains the vault. Aggregators automate compounding, but they cannot remove market risk or smart-contract risk. Some platforms show very high APYs that come from newly issued tokens, and those rewards can lose most of their value quickly. Never deposit money you cannot afford to lose."
  - question: "How are yield aggregator earnings taxed in India?"
    answer: "Gains from crypto, including rewards earned through DeFi platforms, generally fall under India's 30% tax on virtual digital assets, and a 1% TDS may apply on transfers above the threshold. Keep a record of every deposit, reward and withdrawal, because the tax is calculated per transaction. Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing."
---

A yield aggregator is a DeFi tool that takes the rewards you earn from yield farming and reinvests them for you, automatically and repeatedly. Instead of claiming small rewards yourself, paying gas fees each time and depositing them back by hand, you put your funds into a "vault" and the aggregator does the repetitive work. The idea is simple: your rewards buy more of the same asset, which then earns more rewards, and the cycle repeats — compounding without you having to watch the screen all day.

If you have read our guides on yield farming and liquidity pools, you already know the basics. This guide explains what an aggregator adds on top, how the vaults actually work, where the extra return comes from, and — most importantly — what can go wrong.

> **Educational content only.** This is not financial advice. DeFi platforms carry real risks, including smart-contract bugs and total loss of funds — never deposit money you can't afford to lose.

## What Is a Yield Aggregator?

A yield aggregator is a smart contract — a piece of code running on a blockchain — that pools money from many users and runs a farming strategy on their behalf. When you deposit tokens into an aggregator's vault, you receive a vault token in return. That vault token represents your share of the vault, and its value rises as the strategy earns and reinvests rewards.

The word "aggregator" matters here. The vault does not invent yield out of thin air. It aggregates, or gathers, the rewards from an existing source — a liquidity pool, a lending market, or a staking programme — and then compounds them. You could do the same thing yourself: claim rewards from a farm, swap them for the token you originally deposited, and deposit again. An aggregator simply automates that loop, and because it does it for hundreds of users at once, the gas cost of each compounding round is shared instead of falling on one person.

A simple analogy helps. Imagine you run a small shop and every evening you earn a little profit. You could walk to the bank every night and deposit it, but the trip costs time and money. A yield aggregator is like a helper who collects the day's profit from many shops at once, makes one trip to the bank, and adds the money to each shop's account. The profit is the same — the helper just makes the process cheaper and more frequent.

## How Auto-Compounding Actually Works

Auto-compounding sounds technical, but the loop has only a few steps:

1. **You deposit.** You send tokens — say, a stablecoin pair or a single asset — into the vault. The vault gives you a vault token showing your share.
2. **The vault farms.** The smart contract deposits your tokens into a yield source, such as a decentralised exchange liquidity pool or a lending protocol.
3. **Rewards arrive.** The farm pays rewards, usually in the farm's own token, at regular intervals.
4. **The vault harvests.** At set times, the contract claims those rewards on behalf of everyone in the vault.
5. **Rewards are reinvested.** The contract swaps the reward tokens back into the original deposited asset and adds them to the position.
6. **Your share grows.** Because the position is now larger, the next round of rewards is slightly bigger, and the cycle repeats.

The key detail is frequency. A single user claiming rewards every day would pay a gas fee each time, and on some networks that fee can eat the entire reward. By batching many users together, the vault can compound far more often — sometimes several times a day — while splitting one gas bill across everyone. That is the main practical advantage an aggregator offers over doing it yourself.

Most aggregators also charge a small performance fee, usually a percentage of the rewards harvested, plus sometimes a withdrawal fee. These fees pay for the automation and the developers who maintain the strategies. Always check the fee page before depositing, because fees quietly reduce the return the advertised APY promises.

## Yield Aggregator vs Yield Farming: What's the Difference?

People often use the two terms interchangeably, but they describe different things. Yield farming is the activity; a yield aggregator is a tool that performs that activity for you.

| Feature | Yield farming (manual) | Yield aggregator (vault) |
| --- | --- | --- |
| Who claims rewards | You, manually | The smart contract, automatically |
| Compounding | Only when you act | On a schedule, often many times a day |
| Gas costs | You pay every claim | Shared across all vault users |
| Effort | Regular monitoring and clicks | Deposit once, then mostly hands-off |
| Control | You choose each farm and move funds | The strategy is fixed by the vault |
| Extra risk | Farm and token risk | Same, plus the vault's own smart-contract risk |
| Fees | Gas only | Gas plus a performance fee |

Neither option is "better" in every case. Manual farming gives you full control and no performance fee, but it costs more gas and more of your time. An aggregator saves time and gas, but adds another layer of code you must trust, plus fees. Beginners often prefer aggregators because the automation removes the fiddly parts — but that convenience should never replace understanding the risks.

## Where Does the Extra Yield Come From?

An aggregator does not create new money. The returns come from the same sources as any yield farm, and it helps to know them before you trust a number on a screen:

- **Trading fees.** If the vault supplies liquidity to a decentralised exchange, it earns a share of the fees traders pay on every swap.
- **Lending interest.** If the vault lends assets to borrowers, it earns interest on those loans.
- **Reward tokens.** Many farms pay extra tokens to attract liquidity. These are often the biggest part of the advertised APY — and the most fragile part, because a new token's price can fall sharply.
- **Compounding itself.** Reinvesting rewards means the position grows, so future rewards are calculated on a larger base. This is real, but it is a multiplier on the underlying return, not a separate source of income.

That last point is where beginners get misled. An aggregator can honestly advertise a high APY, and that APY can still be mostly reward tokens that lose value, or it can be calculated from a short period when fees were unusually high. A 200% APY that comes from a token which then falls 80% in a week is not a 200% return in real terms. Look at what the yield is paid in, not just the headline number.

## The Risks You Must Understand First

Auto-compounding removes some chores, but it adds risks of its own. Read these before putting any money in:

- **Smart-contract risk.** The vault itself is code, and code has bugs. If the vault contract is exploited, deposits can be drained — and unlike a bank, there is no regulator to refund you. Prefer vaults whose contracts have been audited, but remember an audit is a review, not a guarantee.
- **Underlying farm risk.** The vault deposits into another protocol, so that protocol's bugs, hacks or failures become your problem too. You are trusting two layers of code, not one.
- **Impermanent loss.** If the vault supplies liquidity to a token pair, a big price move in one token can leave you with less value than if you had simply held both tokens. Our impermanent loss guide explains the maths.
- **Reward-token collapse.** High APYs often depend on a newly issued token. If that token's price falls, the real return falls with it — sometimes to near zero.
- **Strategy and admin risk.** Some vaults let a team change the strategy, pause deposits, or upgrade the contract. That flexibility can protect users, but it also means you are trusting the people behind the vault, not just the code.
- **Depeg risk.** Vaults built on stablecoins can lose value if a stablecoin loses its peg, as explained in our stablecoin depeg guide.
- **No insurance and no regulator in India.** There is no DICGC-style protection for DeFi deposits, and no Indian authority can reverse a smart-contract loss. If the funds leave your wallet, they are gone.

A practical rule: if you cannot explain where the yield comes from in one sentence, do not deposit. "Trading fees from a busy pool" is an answer. "The website says 500% APY" is not.

## Yield Aggregators and India: Tax, Access and Records

For Indian users, the practical picture has a few extra layers. Most yield aggregators are decentralised protocols with no Indian office, no KYC desk and no customer support number. You interact with them from a self-custody wallet, usually after buying crypto on a FIU-IND registered Indian exchange and transferring it out. That means you are responsible for everything: the wallet, the network choice, the approvals and the records.

Tax is the part beginners most often forget. Rewards earned through a vault, and any gains when you withdraw, generally fall under India's 30% tax on virtual digital assets, and a 1% TDS may apply on transfers above the threshold. Because a vault compounds many small rewards automatically, the number of taxable events can grow quickly — and each one should be recorded with its date and value in rupees. Keep a simple spreadsheet: deposit date and amount, vault name, each withdrawal, and the rupee value at the time. Our guide on keeping crypto tax records has a field-by-field template you can copy.

Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing.

Also beware of India-targeted scams that use the aggregator name. Fake Telegram groups promise "guaranteed daily returns" from a vault, fake websites copy a real aggregator's design and ask you to connect your wallet, and fake support accounts ask for your seed phrase to "fix" a stuck deposit. A real aggregator never asks for your seed phrase, never guarantees returns, and never runs its support through random Telegram messages. If a link arrives in a message, type the site's address yourself instead of clicking it.

## A 5-Minute Checklist Before Using a Yield Aggregator

Run through this list before any deposit, and skip the vault if several boxes stay empty:

1. **Can you name the yield source?** Trading fees, lending interest, or reward tokens — and which one is the biggest share?
2. **Has the vault been audited?** Look for a public audit report from a known firm, and check whether the audited code matches the live contract.
3. **How long has it run?** A vault with months of history and a public track record is easier to judge than one launched yesterday.
4. **What are the fees?** Find the performance fee and any withdrawal fee, and subtract them mentally from the advertised APY.
5. **What is the reward token doing?** If most of the APY is a new token, check its price history — a falling reward token quietly erases the headline return.
6. **Is the team or code transparent?** Public code, a clear strategy description and a way to contact the team are all good signs. Anonymous teams with closed code are a warning.
7. **Are you using a separate wallet?** Keep your main holdings in a different wallet from the one you use to explore DeFi. That way, a bad approval can only touch the small amount you chose to risk.
8. **Can you afford to lose it?** If the answer is no, the deposit is too big. Start with an amount you would be comfortable losing entirely.

## Frequently Asked Questions

**Is a yield aggregator the same as yield farming?**

No. Yield farming is the activity of earning rewards by providing liquidity or lending in DeFi. A yield aggregator is a tool that does that farming for you — it deposits your funds into a farming strategy and automatically reinvests the rewards, so the compounding happens without you claiming and redepositing manually. Think of farming as the work and the aggregator as the helper that does the repetitive part.

**Can I lose money using a yield aggregator?**

Yes. The value of your deposit can fall if the tokens involved drop in price, if the underlying farm is exploited, or if a smart-contract bug drains the vault. Aggregators automate compounding, but they cannot remove market risk or smart-contract risk. Some platforms show very high APYs that come from newly issued tokens, and those rewards can lose most of their value quickly. Never deposit money you cannot afford to lose.

**How are yield aggregator earnings taxed in India?**

Gains from crypto, including rewards earned through DeFi platforms, generally fall under India's 30% tax on virtual digital assets, and a 1% TDS may apply on transfers above the threshold. Keep a record of every deposit, reward and withdrawal, because the tax is calculated per transaction. Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing.

## The Bottom Line

A yield aggregator is a useful piece of DeFi machinery: it takes the repetitive job of claiming and reinvesting farming rewards and does it for you, cheaply and on schedule. For a beginner, that automation is genuinely helpful — it removes gas-cost maths and daily chores from the equation.

But the automation only changes the chores, not the risks. The yield still comes from trading fees, lending interest or newly issued reward tokens; the vault still adds its own smart-contract risk on top of the farm's; and in India, every reward is still a taxable event that you must record yourself. The right way to approach an aggregator is as a tool you understand, not as a machine that prints returns.

If you are curious, start small. Pick one established vault, read its strategy page, run the 5-minute checklist above, and deposit an amount you can afford to lose. Watch how the vault token's value moves over a few weeks and compare it with simply holding the original tokens. That small, honest experiment will teach you more about yield aggregators than any APY number on a website ever will.

Next, you may want to read our guides on [yield farming](/blog/what-is-yield-farming-defi-rewards-india-guide), [impermanent loss](/blog/what-is-impermanent-loss-india-guide) and [how to keep crypto tax records](/blog/how-to-keep-crypto-records-india-tax-filing) — together, they cover the three things every aggregator user needs: where yield comes from, what it can cost, and how to report it.
