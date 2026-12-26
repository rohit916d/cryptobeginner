---
noindex: true
title: "Buda Data Breach: 190,000 Users Exposed — India Guide"
category: "Security"
excerpt: "Buda says a guessed password exposed billing data for 190,000 users. What was taken, what stayed safe, and what Indian crypto users should check now."
read_time: 9
author: Crypto Beginner Editorial Team
cover_image: "/covers/security.jpg"
created_at: "2026-11-30T09:55:00+00:00"
faqs:
  - question: "What happened in the Buda data breach?"
    answer: "Latin American crypto exchange Buda said an attacker guessed the password of an external collaborator's account on its Odoo accounting system and copied billing data belonging to about 190,000 customers. Buda detected and blocked the access on 19 November 2026 and disclosed the incident publicly on 26 November; the story was widely reported on 30 November. The exposed records included names, national identification numbers and billed commissions, with email addresses, phone numbers and home addresses exposed for some customers in Colombia and Peru."
  - question: "Was any cryptocurrency stolen in the Buda breach?"
    answer: "Buda says it has found no evidence that the attacker reached its trading platform, customer wallets, funds or client accounts, and that customer funds remain safe. The accounting system runs separately from the exchange's trading infrastructure and does not store customer passwords or account balances, according to the exchange. The breach is therefore a data-exposure incident, not a theft of crypto — but the exposed identity data can still be used for phishing and identity fraud, which is why Buda has urged affected users to enable two-factor authentication and change reused passwords."
  - question: "What should Indian crypto users do after a breach like Buda's?"
    answer: "Check whether your exchange has sent you any security notice, and act on it rather than ignoring it. Turn on two-factor authentication, use a unique password for every exchange, and treat any unexpected message claiming to be from an exchange as suspicious until you verify it through the exchange's official app or website. Indian exchanges hold PAN and Aadhaar details under FIU-IND KYC rules, so the same kind of identity data Buda lost is on file in India too. This guide is educational only and does not recommend buying, selling or holding any asset."
---

## Buda Data Breach: 190,000 Users' Records Exposed

A Latin American crypto exchange has disclosed that an attacker guessed a single password and walked away with the personal and billing records of about 190,000 customers. The Buda data breach, disclosed on 26 November 2026 and widely reported on 30 November, did not touch customer funds — but it exposed names and national identity numbers, the kind of data that cannot be changed the way a password can. This guide explains what happened at Buda, what was taken, what stayed safe, why the attack worked, and what Indian crypto users should check on their own accounts today.

> **Educational content only.** This is not financial advice. Crypto markets are volatile — never invest money you can't afford to lose. This guide explains a reported security incident; it does not recommend buying, selling or holding any asset, and every figure about the incident is attributed to the outlet or disclosure cited.

## What Happened at Buda

Buda.com is a crypto exchange operating in Chile, Colombia and Peru, with more than 800,000 accounts across its three markets, according to the exchange's own website. On Thursday 26 November, Buda co-founder Juan Ignacio Donoso published a security notice on the exchange's blog disclosing an intrusion into its billing records. The story was picked up the same week by Cointelegraph, and on 30 November it was reported by The Times of India, Crypto Briefing, ByteEU, CryptoBreaking and several other outlets — the same-day coverage that marks a genuine news event rather than a single report.

The sequence, as Buda describes it, is short:

| When | What happened |
|---|---|
| November 2026 | An attacker gains access to Buda's Odoo accounting system through the account of an external collaborator, after guessing that person's password |
| 19 November 2026 | Buda detects the unauthorised access and blocks it |
| 26 November 2026 | Buda publishes its public disclosure, in a blog post by co-founder Juan Ignacio Donoso |
| 30 November 2026 | The incident is widely reported by Cointelegraph, The Times of India, Crypto Briefing and other outlets |

Buda has not said how long the attacker had access before the intrusion was detected on 19 November, and it has not published a country-by-country breakdown of the affected users. Those are open questions, and they matter: the longer an intruder sits inside a system, the more data they can copy, and the more useful a country breakdown would be to the people deciding how worried to be.

The scale is what makes the incident notable. About 190,000 affected customers out of more than 800,000 accounts means roughly a quarter of Buda's user base had billing records exposed. That is a large share for an incident that began with one guessed password on one collaborator's account — and it is the reason the story travelled as far as it did.

## What Data Was Exposed

The records copied from the accounting system were billing records, not trading records. Buda and the reporting agree on the core fields, with the details varying by country:

| Data exposed | Who was affected |
|---|---|
| Names | Every affected account |
| National identification numbers | Every affected account |
| Billed commission records | Every affected account |
| Email addresses and phone numbers | Customers in Colombia, and some in Peru |
| Residential addresses | "In most cases" for customers in Colombia, and some customers in Peru |
| Contact details of collaborators and service providers | A small number of people |

Two limits are worth stating plainly, because they separate this incident from the exchange hacks that dominate crypto headlines. First, Buda says copies of identity documents were not compromised — the exposure was the numbers and names in the billing system, not scanned documents. Second, the accounting system does not store customer passwords or account balances, according to the exchange, so neither was in the data that was copied.

That distinction matters, but it should not be read as reassurance. A name plus a national identification number plus a home address is the raw material of identity fraud: it is the combination that lets a scammer open accounts, impersonate a victim to a bank or a support desk, or craft a phishing message that looks convincingly personal. And unlike a password, a national ID number cannot be rotated. Buda's own reporting notes the risk in unusually direct terms: security analysts cited in the coverage raised the possibility of physical intimidation or robbery aimed at known crypto holders — the "wrench attack" risk that follows when a list of crypto users and their home addresses leaks.

## How a Guessed Password Opened the Door

The attack method is the most instructive part of the story, because it is also the most ordinary. The attacker did not break Buda's trading platform, defeat its encryption, or exploit a smart-contract bug. According to Buda's disclosure, the attacker guessed the password of an external collaborator's account on Odoo, an accounting system that runs separately from the exchange's main infrastructure, and used that account to reach the billing records.

Three things made that possible, and each one is a lesson in itself.

**A third-party account with access to sensitive data.** The compromised account belonged to an external collaborator, not a Buda employee. Exchanges, like most companies, give outside accountants, auditors and service providers access to internal systems — and each of those accounts is a door into the building. Buda's co-founder said the exchange had found no evidence of access to the platform, wallets, funds or client accounts, which is consistent with the attacker entering through a side system rather than the front door. The lesson is that security is only as strong as the weakest account with access, including accounts held by people who do not work for the company.

**A password that could be guessed.** Buda says the password was guessed, not stolen in a separate breach or phished. A guessable password means a short, common or reused credential — the kind that falls to automated guessing in minutes. The exchange has not said whether the account had two-factor authentication enabled, but a guessed password succeeding at all suggests the account was protected by a password alone. This is the same failure mode that has appeared in breach after breach: the security of an entire customer database resting on one person's choice of password.

**A billing system connected to identity data.** The Odoo system held names, national ID numbers and commission records for 190,000 customers. Billing systems are easy to treat as back-office plumbing, less sensitive than the trading engine — but they hold the identity data that KYC rules require exchanges to collect. When a billing system is reachable from an external collaborator's account, the identity data inside it is reachable too.

Buda said it replaced the compromised credentials after the intrusion and notified the relevant regulatory authorities. It also advised customers to enable two-factor authentication — Buda calls its version "dynamic keys", a form of rotating one-time code — to change reused passwords, and to stay alert for phishing attempts. What the exchange has not announced, according to the reporting, is a third-party forensic review or an identity-monitoring service for affected users. Those are open questions that affected customers in Chile, Colombia and Peru will be watching.

## What Stayed Safe — and What Buda Says It Did Next

Buda's central claim, repeated in its disclosure and in every report of the incident, is that the intrusion never moved beyond the billing workflow. Co-founder Juan Ignacio Donoso said: "We have not found any evidence of access to the platform, wallets, funds or client accounts." The exchange says customer funds remain secure and unaffected, and that the trading platform itself was not touched.

That claim is plausible on the facts as reported — the accounting system is separate from the trading infrastructure, and a billing-system intrusion has no obvious path to a wallet — but it is also, for now, Buda's own assessment. No independent forensic report has been published, and the reporting notes that gap explicitly. Readers should treat the "funds safe" statement as the exchange's position, which the available evidence supports, rather than as a verified finding.

What Buda did after the intrusion follows the standard incident playbook: detect and block the access on 19 November, replace the compromised credentials, notify regulators, and publish a disclosure a week later, on 26 November. The one-week gap between detection and disclosure is normal for an incident of this kind — companies typically confirm the scope of an intrusion before announcing it — but it also means affected users learned about the exposure a week after it was stopped.

## Why This Matters for Indian Crypto Users

Buda operates in Chile, Colombia and Peru, and no Indian users are among the 190,000 affected. The story still matters in India, for three reasons that have nothing to do with geography.

**Indian exchanges hold the same data.** Every Indian exchange registered with FIU-IND collects the same identity documents Buda held: PAN, Aadhaar, bank details and a photograph, as part of mandatory KYC. The Buda breach shows what happens when that data sits in a system that a third party can reach with a guessed password. The risk is not theoretical in India either — Indian exchanges use the same kinds of accounting, support and vendor systems, with the same outside collaborators, as Buda does. A breach of an Indian exchange's billing or support system would expose the same fields: names, government ID numbers, addresses and phone numbers.

**The same vendor risk exists in India.** The pattern of the Buda breach — an outside party's account, a weak password, a connected back-office system — is the same pattern behind a run of crypto data exposures this year. The BigGo analysis of the Buda incident lists Zaif, CoinTrade, Trezor, Keystone and Coinbase among the companies whose customer data has been exposed through partners or adjacent systems rather than through a direct attack on the exchange itself. In India, the same structure applies: exchanges rely on vendors for KYC verification, customer support, cloud hosting and payment processing, and each vendor is a potential entry point. The Bharat Web3 Association, the industry's self-regulatory body, asked Indian exchanges on 24 November to review their products and overseas arrangements within 60 days — and vendor security is part of what such a review has to cover.

**Exposed identity data is the raw material for the scams Indian users already face.** India has seen a steady stream of crypto fraud cases through 2026, from the Enforcement Directorate's searches at CoinDCX and Delta Exchange in early November to the Andhra Pradesh CID's ₹15 crore fraud bust the same month. The common thread in those cases is impersonation: scammers posing as exchange staff, tax officers or investment advisers, using personal details to sound legitimate. A leaked list of names, phone numbers and addresses makes those scams easier to run and harder to spot. That is the real cost of a breach like Buda's — not the data itself, but the phishing, SIM-swap attempts and fake support calls that follow it.

There is also a tax angle worth noting for Indian users who hold crypto on offshore exchanges. Gains on virtual digital assets are taxed at a flat 30%, with 1% TDS on transfers, and losses cannot be set off. Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were last checked in December 2026. Verify the latest rules before filing. A data breach does not change that tax treatment, but it is a reminder that holding crypto on any exchange — Indian or offshore — means trusting that exchange with both your money and your identity documents.

## What Indian Users Should Check Today

A breach at a foreign exchange is a good prompt to audit your own accounts. These checks take minutes, and they address exactly the failure modes the Buda incident exposed:

1. **Turn on two-factor authentication everywhere.** Every exchange you use should have 2FA enabled, preferably with an authenticator app rather than SMS. Buda's own advice to its users was to enable its dynamic-key second factor — the same advice applies to Indian exchanges.
2. **Use a unique password for each exchange.** A password guessed on one service should never open another. If you have reused a password across exchanges, change it now, and use a password manager rather than memory.
3. **Check whether your exchange has sent you a security notice.** Exchanges disclose breaches by email and in-app notice. Search your inbox for messages from your exchanges, and do not ignore them — a notice you miss is a warning you never received.
4. **Treat unexpected exchange messages as suspicious.** After a breach, phishing messages spike: fake "security alerts", fake password-reset links, fake support calls. Verify any message by opening the exchange's official app or typing its web address yourself — never by clicking a link in the message.
5. **Check what data your exchange holds about you.** Your exchange's privacy policy and account settings show what KYC data it stores. You cannot withdraw your PAN or Aadhaar from an exchange you use, but knowing what is on file tells you what is at risk if that exchange is breached.
6. **Consider self-custody for long-term holdings.** Crypto held in a wallet you control is not exposed when an exchange's billing system is breached. Self-custody carries its own risks — losing a seed phrase means losing the funds — but it removes the exchange as a single point of failure for your identity data as well as your coins.

None of these steps requires buying, selling or moving anything. They are hygiene: the same habits that would have stopped the Buda intrusion at the password-guessing stage, applied to your own accounts.

## The Bigger Pattern: Third-Party Breaches Keep Hitting Crypto

Buda is not an isolated incident. It is the latest in a sequence of 2026 breaches in which the attacker came through a side door — a vendor, a partner, a back-office system — rather than through the exchange's own defences.

This site has covered several of them. The Gnosis Pay breach in November exposed card numbers, CVVs and home addresses through a legacy consumer-card system. The SignalPlus incident the same month saw Binance and Deribit revoke all API keys linked to the trading platform after an engineer's computer was compromised through a fake meeting invite. The DarkSword investigation traced more than $4 million in wallet drains to vulnerabilities in iOS versions. And the Binance hack itself, the largest theft on record at $6.34 billion, began with a tampered software download and a fake job interview — social engineering aimed at people, not code.

The pattern is consistent enough to state plainly: in 2026, the weakest link in crypto security has usually been a person, a password or a partner, not a blockchain. Exchanges spend heavily on securing their trading engines and wallets, and attackers have responded by going around them — through the accounting system, the card provider, the API key, the vendor's laptop. Buda fits that pattern exactly: the trading platform was never breached, because it never needed to be.

For Indian users, the practical conclusion is that the exchange you choose matters less than the habits you keep. No exchange can promise that a vendor's password will never be guessed. What you can control is whether your own accounts have two-factor authentication, unique passwords and a healthy suspicion of unexpected messages — and whether your long-term holdings sit in a wallet you control rather than on an exchange's servers.

## What Is Still Unknown

Several facts about the Buda breach remain unconfirmed, and honest reporting should name them rather than fill the gaps.

First, Buda has not said how long the attacker had access to the accounting system before the intrusion was detected on 19 November. A brief intrusion and a long one have very different implications for how much data was copied and whether it was copied more than once.

Second, there is no country-by-country breakdown of the 190,000 affected users, so the split between Chile, Colombia and Peru is unknown — and with it, how many people in each country had their home address exposed.

Third, no third-party forensic review has been announced, and no identity-monitoring service has been offered to affected users, according to the reporting. Buda's statement that funds and accounts were untouched is the exchange's own assessment, and it has not yet been independently verified.

Fourth, the identity of the attacker is unknown, and no law-enforcement action has been reported. The disclosure describes a password-guessing attack by an unknown party, with no attribution to any group.

These gaps do not change the core facts — 190,000 records, a guessed password, a billing system, no funds touched — but they are the reason this guide attributes every claim to Buda or to the outlet that reported it, and why affected users should watch for follow-up disclosures from the exchange.

## How This Differs From the Gnosis Pay Breach

Readers who followed this site's coverage of the Gnosis Pay breach in November may wonder whether the Buda incident is the same story twice. It is not, and the differences are worth stating plainly.

The Gnosis Pay breach exposed payment-card data — full card numbers, expiry dates, CVVs, names, home addresses and linked wallet addresses — from a legacy consumer-card system, and it affected users of a crypto card product. The Buda breach exposed identity and billing data — names, national ID numbers and commission records — from an accounting system, and it affected users of a spot exchange. The attack methods differ too: Gnosis Pay involved unauthorised access to a card system, while Buda involved a guessed password on an external collaborator's account.

The two incidents share a theme — customer data exposed through a system that was not the exchange's trading engine — but they are different breaches, at different companies, through different doors, exposing different data. The Gnosis Pay post remains the right reference for card-data exposure; this post covers the accounting-system, identity-data angle that Buda represents.

## Keep Learning

- [Gnosis Pay Breach: Crypto Card Data Exposed in India](/blog/gnosis-pay-breach-crypto-card-data-india-guide) — the November breach that exposed card numbers, CVVs and home addresses, and what Indian card users should check.
- [SignalPlus Hack: API Keys Revoked — India Safety Guide](/blog/signalplus-hack-api-keys-revoked-india-guide) — how a fake meeting invite compromised an engineer's computer, and why Binance and Deribit revoked every linked API key.
- [What Is Self-Custody? Taking Crypto Off Exchanges Safely](/blog/what-is-self-custody-india-guide) — how holding crypto in a wallet you control removes the exchange as a single point of failure, and the seed-phrase risks to manage.

## The Bottom Line

On 26 November 2026, Latin American exchange Buda disclosed that an attacker had guessed the password of an external collaborator's account on its Odoo accounting system and copied billing data belonging to about 190,000 customers — roughly a quarter of its user base. The exposed records included names, national identification numbers and billed commissions, with email addresses, phone numbers and home addresses exposed for some customers in Colombia and Peru. Buda detected and blocked the access on 19 November and says it found no evidence that the attacker reached its trading platform, wallets, funds or client accounts. The incident was widely reported on 30 November by Cointelegraph, The Times of India, Crypto Briefing and others. For Indian users, the lesson is direct: the identity documents Indian exchanges hold under FIU-IND KYC rules face the same vendor-password risk, and the defences that matter most are the ones you control — two-factor authentication, a unique password for every exchange, suspicion of unexpected messages, and self-custody for long-term holdings.
