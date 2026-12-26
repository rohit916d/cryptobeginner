import { useSEO, SITE_ORIGIN } from "../lib/seo";

const CONTENT = {
  privacy: {
    title: "Privacy Policy",
    description: "How Crypto Beginner collects, uses, and protects your information.",
    sections: [
      ["What we collect", "We collect minimal data: page analytics, contact-form submissions you voluntarily provide, newsletter email addresses you voluntarily submit, and standard server logs. We do not run ads and we do not sell user data."],
      ["Newsletter", "If you subscribe to our newsletter, we store your email address solely to send you educational emails. We never share it with third parties. You can unsubscribe at any time using the unsubscribe option in any newsletter signup box, and your address is then deleted from our list."],
      ["How we use it", "To improve content, respond to your messages, send newsletters you requested, and detect abuse. That's it."],
      ["Cookies", "We use first-party cookies for analytics and session continuity. You can disable them in your browser at any time. See our Cookie Policy for details."],
      ["Third parties", "Our market data is sourced from CoinGecko. No data is sold."],
      ["Your rights", "You may request deletion of your contact submissions or newsletter subscription by emailing hello@cryptobeginner.in."],
      ["Updates", "We may update this policy. Significant changes will be reflected on this page with a new date."],
    ],
  },
  terms: {
    title: "Terms & Conditions",
    description: "By using Crypto Beginner, you agree to these terms.",
    sections: [
      ["Educational content only", "All content on this platform is provided for educational purposes only. It does not constitute financial, investment, legal, or tax advice."],
      ["No guarantees", "Cryptocurrency markets are volatile. Past performance never indicates future returns. We make no guarantees about accuracy, completeness, or timeliness of any content."],
      ["Use at your own risk", "Any actions you take based on information from this site are entirely at your own risk. We accept no liability for any losses."],
      ["Intellectual property", "All content is © Crypto Beginner (cryptobeginner.in). You may quote with attribution but not republish in full without permission."],
      ["Acceptable use", "Do not use this site to spread misinformation, harm others, scrape data aggressively, or engage in illegal activity."],
      ["Changes", "We may update these terms at any time. Continued use of the site constitutes acceptance."],
    ],
  },
  "editorial-policy": {
    title: "Editorial Policy",
    description: "How Crypto Beginner researches, writes, fact-checks and corrects its crypto guides for Indian beginners.",
    sections: [
      ["Who writes our content", "Crypto Beginner is founded and edited by Rohit Prajapati. Every guide is researched, written and reviewed by our editorial team under his direction, and published under an accountable byline — never anonymously."],
      ["How we research", "We start from primary sources wherever possible: official project documentation, regulator and government notices (including the RBI, SEBI and FIU-IND), exchange announcements, and reputable industry research. News-led articles are cross-checked against at least two independent sources before publishing."],
      ["Original content only", "Every article on this site is written from scratch for Indian beginners. We never copy, translate or spin other websites' articles, and we never present anyone else's work as our own."],
      ["Fact-checking and updates", "Figures, tax rules and platform details are checked at the time of writing. When facts change — a tax rule is amended, an exchange changes its policy — we update the article. If you spot an error, email hello@cryptobeginner.in and we will correct it."],
      ["No financial advice", "Our content explains how things work; it never tells you what to buy or sell. We do not publish price predictions, coin picks, or guaranteed-return claims. Crypto is a high-risk asset class — always do your own research and consult a qualified professional before investing."],
      ["Affiliate and sponsored content", "Some services listed on our Recommendations page are affiliate partners. Those links carry a clear disclosure on the page and are marked as sponsored links; partners never pay to influence our guides, and educational articles are never paid placements."],
      ["Corrections", "If we make a mistake, we fix it in the article itself. Reader corrections are always welcome at hello@cryptobeginner.in."],
    ],
  },
  corrections: {
    title: "Corrections Policy",
    description: "How Crypto Beginner handles errors: how to report one, how we review it, and how corrections are marked on the article.",
    updated: "December 2026",
    sections: [
      ["Our commitment", "Crypto rules, tax rates and platform details change often, and despite our fact-checking we will occasionally get something wrong. When that happens, we correct the article openly rather than quietly rewriting history. Accuracy matters more to us than appearances."],
      ["How to report an error", "If you spot a mistake in any guide — a wrong figure, an outdated rule, a broken claim — email hello@cryptobeginner.in with the article link and what you believe is incorrect. A source for the correct information helps us verify it faster, but it is not required."],
      ["How we review reports", "Every correction report is reviewed by our editor against primary sources: regulator and government notices, official documentation, and exchange announcements. If the report is right, we fix the article. If the original was right, we keep it as is — and where a point is genuinely disputed, we say so in the article instead of picking a side silently."],
      ["Material corrections", "A material correction changes a fact a reader might act on — a tax rate, a fee, a security step, a deadline. These are corrected in the article itself and marked with a dated correction note explaining what changed and when. The article's updated date changes only when the content genuinely changes."],
      ["Minor corrections", "Typos, formatting fixes and wording clarifications that do not change meaning are fixed without a correction note. We never use a minor edit to slip in a change to facts, figures or conclusions."],
      ["No silent edits to facts", "We do not silently alter facts, numbers or recommendations in published articles. If the facts change because the world changed — a new tax rule, a platform policy update — the article is updated and the change is dated, so readers can see what was true when."],
      ["Corrections and our editorial standards", "This policy works alongside our Editorial Policy, which explains how we research and fact-check before publishing. Corrections are part of that same standard: research carefully, admit mistakes quickly, and show your work."],
    ],
  },
  "affiliate-disclosure": {
    title: "Affiliate Disclosure",
    description: "How Crypto Beginner earns from affiliate links, and how that never influences our educational guides.",
    updated: "December 2026",
    sections: [
      ["What this disclosure covers", "Crypto Beginner (cryptobeginner.in) is free to read. Some links on our Recommendations page — and only there — are affiliate or referral links to services such as crypto exchanges and wallets. If you sign up through one of those links, we may earn a commission or referral reward at no extra cost to you."],
      ["Where affiliate links appear", "Affiliate links appear mainly on the Recommendations page, and occasionally inside a guide where the tool is directly relevant (for example a tax-reporting tool in a tax guide). Every affiliate link is disclosed on the page where it appears and marked as a sponsored link. No company can pay to be mentioned, ranked or reviewed favourably in a guide."],
      ["How recommendations are chosen", "Services are listed based on criteria that matter to Indian beginners: whether they serve Indian users, KYC and INR deposit options, fees, security practices and ease of use. A commission never decides whether a service is listed, and we remove listings when a service stops meeting those criteria."],
      ["Not financial advice", "A listing on the Recommendations page is not financial advice and not a guarantee that a service is right for you. Cryptocurrency is a high-risk asset class. Always do your own research, check a platform's current fees and regulatory status yourself, and consult a qualified professional before investing."],
      ["Questions", "If anything about how we earn money is unclear, email hello@cryptobeginner.in and we will explain it plainly."],
    ],
  },
  disclaimer: {
    title: "Disclaimer",
    description: "Important: Crypto Beginner provides educational content only, not financial advice.",
    sections: [
      ["Not financial advice", "Nothing on Crypto Beginner is financial, investment, trading, tax, or legal advice. We are educators, not advisors."],
      ["High-risk asset class", "Cryptocurrencies are highly volatile and can lose value rapidly. Many projects fail. Many are scams. Never invest funds you cannot afford to lose entirely."],
      ["Do your own research", "Always do your own research (DYOR) and consult qualified professionals before making financial decisions."],
      ["No endorsements", "Mention of any coin, exchange, wallet, or service in our educational articles is for illustration only and is not an endorsement or recommendation. Our separate Recommendations page lists services we suggest based on our own criteria — those listings may include referral links, as disclosed on that page — but inclusion there is still not financial advice."],
      ["Third-party data", "Market data is provided by CoinGecko. We make no warranty about its accuracy or completeness."],
      ["Stay safe", "Never share your seed phrase, private keys, or passwords with anyone — including anyone claiming to represent Crypto Beginner."],
    ],
  },
};

export default function LegalPage({ slug }) {
  const data = CONTENT[slug];
  useSEO({
    title: data.title,
    description: data.description,
    canonical: typeof window !== "undefined" ? SITE_ORIGIN + window.location.pathname : undefined,
  });

  return (
    <div className="max-w-3xl mx-auto px-4 sm:px-6 py-14 md:py-20" data-testid={`legal-${slug}`}>
      <div className="label-eyebrow">{slug === "editorial-policy" || slug === "corrections" ? "About" : "Legal"}</div>
      <h1 className="mt-3 text-4xl md:text-5xl font-normal text-white tracking-tight">{data.title}</h1>
      <p className="mt-4 text-zinc-400">{data.description}</p>
      <p className="mt-2 text-xs text-zinc-400 font-mono">Last updated: {data.updated || "September 2026"}</p>

      <div className="mt-10 space-y-8">
        {data.sections.map(([h, p]) => (
          <section key={h}>
            <h2 className="text-xl font-bold text-white">{h}</h2>
            <p className="mt-3 text-zinc-400 leading-relaxed">{p}</p>
          </section>
        ))}
      </div>
    </div>
  );
}
