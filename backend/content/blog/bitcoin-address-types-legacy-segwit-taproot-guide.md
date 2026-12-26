---
title: "Bitcoin Address Types: Legacy, SegWit, Taproot Guide"
category: "Bitcoin"
excerpt: "Bitcoin address types explained simply: Legacy, SegWit and Taproot prefixes, fees, compatibility, and what Indian beginners should check before sending BTC."
read_time: 7
author: Crypto Beginner Editorial Team
cover_image: "/covers/bitcoin.jpg"
created_at: "2026-12-11T13:22:17+00:00"
faqs:
  - question: "Can I send Bitcoin from a Legacy address to a Taproot address?"
    answer: "Yes, in most modern wallets Bitcoin can move between address types because they are all on the same Bitcoin network. The sending wallet must support creating that type of transaction, so check your wallet or exchange withdrawal screen before sending a large amount."
  - question: "Which Bitcoin address type has the lowest fees?"
    answer: "SegWit and Taproot addresses generally use block space more efficiently than Legacy addresses, so transactions spending from them often cost less when fees are charged by size. The actual fee still depends on network congestion and the fee rate you choose."
  - question: "Is a bc1q address the same as a bc1p address?"
    answer: "No. Both start with bc1, but bc1q usually indicates a SegWit address and bc1p indicates a Taproot address. Always copy the full address exactly as shown and never change any character yourself."
---

# Bitcoin Address Types: Legacy, SegWit, Taproot Guide

Bitcoin address types can look confusing the first time you withdraw BTC from an Indian exchange. One address starts with `1`, another with `3`, another with `bc1q`, and a newer one with `bc1p`. They are not different coins, and they are not different networks. They are different formats for receiving Bitcoin on the same Bitcoin blockchain, created at different times as the software improved. Understanding the prefix helps you check compatibility, understand why fees can differ, and avoid a costly copy-paste mistake.

> **Educational content only.** This is not financial advice. Crypto markets are volatile — never invest money you can't afford to lose.

Think of address types like postal address formats in India. The house is the same, but the way the address is written can change over the years. Bitcoin kept older formats working while adding newer ones that use space more efficiently and support newer features. That is why your wallet app, a hardware wallet, and an exchange like CoinDCX, WazirX or ZebPay may each show a slightly different-looking receiving address.

## The Four Prefixes Beginners See Most

Most beginners only need to recognise four patterns. The prefix is a clue, not a complete guarantee, so always trust the label your wallet shows alongside the address.

| Address type | Common prefix | Also called | Beginner note |
| --- | --- | --- | --- |
| Legacy | `1...` | P2PKH | Oldest format, widely supported, usually uses more block space |
| Nested SegWit | `3...` | P2SH-P2WPKH | SegWit wrapped in an older-looking format for compatibility |
| Native SegWit | `bc1q...` | Bech32 | Modern format, efficient, lowercase |
| Taproot | `bc1p...` | Bech32m | Newest of the four, supports Taproot features |

If an address starts with `bc1`, look at the next letter. `bc1q` and `bc1p` are not interchangeable labels for the same thing. Copy the whole string exactly. Changing one character to "fix" it can send funds to an address nobody controls.

## Legacy Addresses: The Original Format

Legacy addresses, starting with `1`, come from Bitcoin's early years. They still work, and many services can send to them. Their main drawback is efficiency: transactions that spend from Legacy addresses generally take more space in a block than SegWit or Taproot transactions. When the network is busy and users are competing for limited block space, larger transactions can mean higher fees for the same amount of BTC.

Legacy is not "unsafe" simply because it is old. The bigger beginner risk is using an old, unmaintained wallet app that no longer receives security updates. A well-maintained wallet showing a Legacy address is a different situation from an abandoned app downloaded from a random link. In India, where fake wallet apps circulate through WhatsApp and Telegram, where you downloaded the app matters far more than the first character of the address.

## SegWit: Why bc1q Addresses Became Common

SegWit, short for Segregated Witness, changed how transaction data is organised so block space is used more efficiently. Native SegWit addresses start with `bc1q` and use a format called Bech32, which is designed to be easier to read and includes error detection. That error detection helps wallets catch many typing mistakes before a transaction is broadcast.

Nested SegWit addresses start with `3`. They were a compatibility bridge: SegWit benefits wrapped in a format older software already understood. You may still see `3...` addresses on some exchanges or older wallets. Neither format means your Bitcoin is on a separate chain. Both are Bitcoin.

For an Indian beginner moving a small amount from an exchange to a personal wallet, the practical questions are simple. Does the exchange withdrawal screen accept the address you pasted? Does your receiving wallet show that exact address under Bitcoin, not under another network? And have you compared the full address, not just the first and last few characters? Address-poisoning scams rely on people checking only the ends.

## Taproot: What bc1p Adds

Taproot addresses start with `bc1p`. Taproot is an upgrade that can make some complex spending conditions look more like ordinary transactions on the blockchain, which can help privacy and efficiency in certain setups. For a beginner receiving a normal payment, Taproot does not change the basic job: share the correct address, wait for confirmations, and keep your recovery phrase private.

The main beginner caution with Taproot is compatibility. Most modern wallets support sending to `bc1p` addresses, but an old wallet or a limited exchange withdrawal system might reject one. A rejection is actually helpful — it stops the transaction before anything moves. The dangerous case is not a clear error message; it is sending on the wrong network entirely, such as pasting a Bitcoin address into a field meant for another chain, or choosing a different network on the withdrawal screen because the fee looked cheaper.

## Do Address Types Change Your Fees?

Fees on Bitcoin are mainly about transaction size in virtual bytes and how busy the network is, not about the rupee value you send. Sending ₹2,000 worth of BTC and ₹2,00,000 worth can cost a similar network fee if the transactions are similar in size, because the network is charging for space, not for value. That is why small withdrawals can feel expensive as a percentage, especially when an exchange adds its own withdrawal fee on top of the network fee.

SegWit and Taproot transactions generally use space more efficiently than Legacy ones, so over time many wallets moved to them by default. You do not need to chase the newest format for every payment. If your trusted wallet gives you a `bc1q` address and your exchange accepts it, that is a perfectly normal setup. What matters is using maintained software, checking the address carefully, and doing a small test transfer first when the amount matters.

Remember also that an exchange withdrawal fee is set by the exchange, while the network fee goes to miners. The screen may combine them into one number. Read the breakdown before confirming, and keep a screenshot or record of the transaction ID for your files.

## A Safe Withdrawal Routine for Indian Beginners

Whether you bought BTC with INR through UPI or a bank transfer, the withdrawal routine is the same. First, open your receiving wallet yourself — never through a link someone sent you — and generate a fresh Bitcoin receiving address. Second, copy it directly; avoid typing it by hand. Third, paste it into the exchange withdrawal screen and select the Bitcoin network. Fourth, compare the pasted address with the wallet address in full, in chunks. Fifth, send a small test amount, wait for it to arrive, and only then send the rest.

A fresh address for each receipt is normal and helps privacy. Old addresses usually still work, but reusing one address everywhere makes it easier for anyone to link your payments together on the public blockchain. Your balance is not hidden just because your name is not written next to the address.

Never share your seed phrase or private key to "verify" an address. No exchange, wallet company or support agent needs it. Anyone asking for it in a Telegram group, an Instagram DM or a phone call is running a scam, whatever address format they mention.

## Common Myths About Address Types

One myth is that `bc1p` Bitcoin is a different, newer coin. It is not; it is BTC received at a Taproot address. Another myth is that a Legacy address means the coins are stuck or outdated. They can be spent by the wallet that controls them, though moving them may cost a little more in fees. A third myth is that a shorter-looking or vanity address — one chosen to contain a word — is safer. Vanity addresses add risk if a third-party service generated the keys, because whoever generated them may have kept a copy.

Finally, an address prefix never proves a service is genuine. A scammer's fake exchange site can display a perfectly valid-looking `bc1q` address. Check the app or website itself, use official sources, and be wary of anyone rushing you to withdraw before you have verified where the money is going.

## Records and Tax Notes for India

Keep records of every purchase, withdrawal and sale: date, amount in BTC, value in INR, fees, and transaction IDs. Moving BTC between your own wallets is different from selling it, but clear records make it far easier to explain what happened when you file. Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing. If your situation involves large amounts or income from abroad, a qualified tax professional in India is worth consulting.

## Conclusion: Read the Prefix, Then Slow Down

Legacy `1...`, nested SegWit `3...`, native SegWit `bc1q...` and Taproot `bc1p...` are four chapters of the same Bitcoin story. Newer formats generally use block space better and add features, while older ones remain widely supported. For most beginners, the winning habit is not memorising technical names. It is copying the full address from a trusted wallet, selecting the Bitcoin network, checking every chunk, and testing with a small amount first. Do that, and the prefix becomes useful information instead of a source of fear.

## Keep Learning

- [What Is a Vanity Address? Custom Crypto Addresses Explained](/blog/what-is-a-vanity-address-india-guide/)
