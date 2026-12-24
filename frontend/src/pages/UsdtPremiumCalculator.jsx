import { useMemo, useState } from "react";
import { Link } from "react-router-dom";
import { Calculator, AlertTriangle, Info } from "lucide-react";
import { useSEO, SITE_ORIGIN } from "../lib/seo";

const inputClass =
  "w-full bg-white/[0.03] border border-white/10 rounded-xl px-4 py-2.5 text-white outline-none focus:border-[#C8F169]/40";

function inr(n, digits = 2) {
  return "₹" + n.toLocaleString("en-IN", { minimumFractionDigits: digits, maximumFractionDigits: digits });
}

function bandText(premium) {
  if (premium < 0)
    return "That is a discount, not a premium — USDT is priced below the dollar rate. Double-check both numbers; a genuine discount is rare in India and usually disappears quickly.";
  if (premium <= 2)
    return "That is at the low end of what India has seen in 2026. For most of July–October 2026 the premium sat between about 2.5% and 7%.";
  if (premium <= 5)
    return "That is inside the range India saw for most of 2026 — the premium spent July–October 2026 roughly between 2.5% and 7%, averaging about 5%.";
  if (premium <= 8)
    return "That is elevated. Readings above 5% were common in October–November 2026, and enforcement actions that tightened supply pushed it past 8.5% in June 2026.";
  return "That is very high. The widest reading documented in our guide was +12.85% on 25 November 2026. At this level, re-check both prices before doing anything — and be extra careful about anyone offering USDT far below the market rate.";
}

export default function UsdtPremiumCalculator() {
  useSEO({
    title: "USDT Premium Calculator India — Check the Real Cost",
    description:
      "Free USDT premium calculator for India: enter the USDT price on your exchange and today's USD/INR rate to see the premium %, your effective cost per dollar, and how much extra you pay.",
    keywords:
      "usdt premium calculator, usdt premium india, usdt price india calculator, tether premium india",
    canonical:
      typeof window !== "undefined"
        ? SITE_ORIGIN + "/tools/usdt-premium-calculator/"
        : undefined,
  });

  // Example values from the 5 Nov 2026 reading in our guide — editable.
  const [exchangePrice, setExchangePrice] = useState("100.18");
  const [usdInr, setUsdInr] = useState("94.6");
  const [amount, setAmount] = useState("10000");

  const result = useMemo(() => {
    const price = parseFloat(exchangePrice);
    const rate = parseFloat(usdInr);
    const amt = parseFloat(amount);
    if (!isFinite(price) || !isFinite(rate) || price <= 0 || rate <= 0) return null;
    const premium = (price / rate - 1) * 100;
    const extraPerUsdt = price - rate;
    let spend = null;
    if (isFinite(amt) && amt > 0) {
      const usdtYouGet = amt / price;
      const usdtAtDollarRate = amt / rate;
      spend = {
        amt,
        usdtYouGet,
        usdtAtDollarRate,
        usdtShortfall: usdtAtDollarRate - usdtYouGet,
        extraPaid: amt - usdtYouGet * rate,
      };
    }
    return { price, rate, premium, extraPerUsdt, spend };
  }, [exchangePrice, usdInr, amount]);

  return (
    <section className="max-w-3xl mx-auto px-4 sm:px-6 pt-28 pb-20">
      <div className="block-tag mb-3">
        <span className="dot" />
        FREE TOOL · EDUCATIONAL
      </div>
      <h1 className="text-3xl md:text-5xl font-normal text-white leading-tight">
        USDT Premium Calculator <span className="brand-grad-text italic">for India</span>
      </h1>
      <p className="text-zinc-400 mt-4 leading-relaxed">
        One USDT is designed to be worth one US dollar — but in India it usually costs more
        rupees than a dollar does. That gap is the <strong className="text-zinc-200">USDT premium</strong>.
        Enter the USDT price on your exchange and today's USD/INR rate, and this calculator
        shows the premium, your effective cost per dollar, and how much extra the premium
        takes out of a purchase.
      </p>

      <div className="card-base p-6 mt-8">
        <div className="flex items-center gap-2 text-white font-semibold">
          <Calculator size={18} className="text-[#C8F169]" /> Calculate the premium
        </div>
        <p className="text-xs text-zinc-500 mt-1.5">
          Pre-filled with example values from 5 November 2026 (USDT ₹100.18, dollar ₹94.64).
          Replace them with today's prices — this tool does not fetch live rates.
        </p>
        <div className="grid sm:grid-cols-3 gap-4 mt-5">
          <div>
            <label htmlFor="usdt-price" className="label-eyebrow block mb-1.5">
              USDT price on your exchange (₹)
            </label>
            <input
              id="usdt-price"
              type="number"
              inputMode="decimal"
              min="0"
              step="0.01"
              value={exchangePrice}
              onChange={(e) => setExchangePrice(e.target.value)}
              className={inputClass}
            />
          </div>
          <div>
            <label htmlFor="usd-inr" className="label-eyebrow block mb-1.5">
              USD/INR rate today (₹)
            </label>
            <input
              id="usd-inr"
              type="number"
              inputMode="decimal"
              min="0"
              step="0.01"
              value={usdInr}
              onChange={(e) => setUsdInr(e.target.value)}
              className={inputClass}
            />
            <p className="text-[11px] text-zinc-500 mt-1">
              Check today's rate (e.g. RBI reference rate) and edit if needed.
            </p>
          </div>
          <div>
            <label htmlFor="spend-amount" className="label-eyebrow block mb-1.5">
              Amount you plan to spend (₹, optional)
            </label>
            <input
              id="spend-amount"
              type="number"
              inputMode="decimal"
              min="0"
              step="100"
              value={amount}
              onChange={(e) => setAmount(e.target.value)}
              className={inputClass}
            />
          </div>
        </div>

        {result ? (
          <div className="mt-6">
            <div className="grid sm:grid-cols-3 gap-4">
              <div className="bg-white/[0.03] border border-white/10 rounded-xl p-4">
                <div className="text-[11px] uppercase tracking-[0.15em] text-zinc-500 font-bold">
                  USDT premium
                </div>
                <div className="text-3xl font-bold text-[#C8F169] mt-1">
                  {result.premium >= 0 ? "+" : ""}
                  {result.premium.toFixed(2)}%
                </div>
              </div>
              <div className="bg-white/[0.03] border border-white/10 rounded-xl p-4">
                <div className="text-[11px] uppercase tracking-[0.15em] text-zinc-500 font-bold">
                  Your cost per $1 of USDT
                </div>
                <div className="text-3xl font-bold text-white mt-1">{inr(result.price)}</div>
                <div className="text-xs text-zinc-500 mt-1">
                  vs {inr(result.rate)} for an actual dollar
                </div>
              </div>
              <div className="bg-white/[0.03] border border-white/10 rounded-xl p-4">
                <div className="text-[11px] uppercase tracking-[0.15em] text-zinc-500 font-bold">
                  Extra per USDT
                </div>
                <div className="text-3xl font-bold text-white mt-1">
                  {result.extraPerUsdt >= 0 ? "+" : "−"}
                  {inr(Math.abs(result.extraPerUsdt))}
                </div>
                <div className="text-xs text-zinc-500 mt-1">paid above the dollar rate</div>
              </div>
            </div>

            {result.spend && (
              <div className="bg-white/[0.03] border border-white/10 rounded-xl p-4 mt-4 text-sm text-zinc-300 leading-relaxed">
                Spending <strong className="text-white">{inr(result.spend.amt, 0)}</strong> at{" "}
                {inr(result.price)} per USDT gets you about{" "}
                <strong className="text-white">{result.spend.usdtYouGet.toFixed(2)} USDT</strong>.
                At the dollar rate of {inr(result.rate)}, the same money would buy about{" "}
                {result.spend.usdtAtDollarRate.toFixed(2)} USDT — so the premium costs you
                roughly{" "}
                <strong className="text-[#C8F169]">
                  {result.spend.usdtShortfall.toFixed(2)} USDT ({inr(result.spend.extraPaid, 0)})
                </strong>{" "}
                on this purchase, before any exchange fees or taxes.
              </div>
            )}

            <p className="text-sm text-zinc-400 mt-4 leading-relaxed flex gap-2">
              <Info size={16} className="text-[#C8F169] shrink-0 mt-0.5" />
              <span>{bandText(result.premium)}</span>
            </p>
          </div>
        ) : (
          <p className="text-sm text-zinc-400 mt-6">
            Enter a USDT price and a USD/INR rate above zero to see the premium.
          </p>
        )}
      </div>

      <h2 className="text-2xl font-bold text-white mt-12">What the USDT premium is</h2>
      <p className="text-zinc-400 mt-3 leading-relaxed">
        USDT (Tether) is a stablecoin designed to track the US dollar, so one USDT should cost
        roughly the same number of rupees as one dollar. In India it rarely does. When USDT
        trades at ₹100 while the dollar is ₹94.64, buyers are paying about 5.7% more for a
        digital dollar than for a real one — that percentage is the premium. The formula is
        simple: <strong className="text-zinc-200">premium % = (USDT price ÷ USD/INR rate − 1) × 100</strong>.
        Our full guide,{" "}
        <Link to="/blog/usdt-premium-india-guide" className="text-[#C8F169] hover:underline">
          Why USDT Costs More in India
        </Link>
        , tracks how this gap has moved through 2026.
      </p>

      <h2 className="text-2xl font-bold text-white mt-10">Why India has a USDT premium</h2>
      <p className="text-zinc-400 mt-3 leading-relaxed">
        India buys more crypto than it sells, so demand for USDT — the main way Indians move
        into and out of crypto — consistently outruns the supply that reaches Indian
        exchanges. Three structural factors keep supply tight: a 1% tax deducted at source
        (TDS) on crypto transfers, a 30% tax on crypto gains, and cautious banking channels
        for crypto businesses. When buyers compete for a limited pool of tokens, the rupee
        price rises above what the dollar exchange rate implies. Enforcement actions that
        squeeze supply have pushed the premium past 8.5% within a weekend, it stretched
        to +12.85% on 25 November 2026, and it cooled to about +5.3% by 24 December 2026
        (about ₹97.81 per USDT against a ₹92.85 dollar reference). (Tax note: crypto tax rules can change — the 30%
        rate and 1% TDS described here were current as of September 2026. Verify the latest
        rules before filing.)
      </p>

      <h2 className="text-2xl font-bold text-white mt-10">What range is normal?</h2>
      <p className="text-zinc-400 mt-3 leading-relaxed">
        There is no official "normal", but the readings documented in our guide give a sense
        of scale: through July–October 2026 the premium mostly sat between about 2.5% and
        7% (30-day average near 5%), it was 5.97% on 5 November 2026, it spiked to
        +12.85% on 25 November 2026, and it cooled to about +5.3% by 24 December 2026. A premium in low single digits is unremarkable for
        India; anything in double digits means supply is under real strain. Remember the
        premium also works in reverse when you sell: if it shrinks between your buy and
        sell, part of your return disappears even if USDT stays at $1 globally.
      </p>

      <h2 className="text-2xl font-bold text-white mt-10">Red flags to watch for</h2>
      <ul className="text-zinc-400 mt-3 space-y-2.5 leading-relaxed list-none">
        <li className="flex gap-2">
          <AlertTriangle size={16} className="text-[#C8F169] shrink-0 mt-1" />
          <span>
            <strong className="text-zinc-200">USDT offered far below the market rate.</strong>{" "}
            If every exchange shows a 6% premium and someone offers you USDT at the dollar
            rate or below, it is almost certainly a scam or a frozen-funds trap.
          </span>
        </li>
        <li className="flex gap-2">
          <AlertTriangle size={16} className="text-[#C8F169] shrink-0 mt-1" />
          <span>
            <strong className="text-zinc-200">Informal routes that "avoid" the premium.</strong>{" "}
            Moving rupees abroad to buy crypto runs into India's foreign-exchange rules
            (FEMA and the Liberalised Remittance Scheme), and offshore buying does not remove
            Indian tax on gains.
          </span>
        </li>
        <li className="flex gap-2">
          <AlertTriangle size={16} className="text-[#C8F169] shrink-0 mt-1" />
          <span>
            <strong className="text-zinc-200">Comparing only one exchange.</strong> Prices
            differ between platforms by a rupee or more, so a single quote is not the whole
            market. Check two or three FIU-registered exchanges before judging the premium.
          </span>
        </li>
      </ul>

      <h2 className="text-2xl font-bold text-white mt-10">USDT to INR: what the rate actually means</h2>
      <p className="text-zinc-400 mt-3 leading-relaxed">
        When people search "usdt to inr" or "usdt price in india", the number they find is
        not an official exchange rate — it is the market price of one USDT in rupees on
        Indian exchanges, and it moves through the day. It has two parts: the{" "}
        <strong className="text-zinc-200">USD/INR rate</strong> (what one real dollar costs
        in rupees) plus the <strong className="text-zinc-200">India premium</strong>{" "}
        described above. So if the dollar is ₹94.64 and USDT trades at ₹100.18, the
        "USDT to INR rate" is ₹100.18 — but only ₹94.64 of that is the dollar; the other
        ₹5.54 is the premium. Converting in the other direction works the same way: to
        find how many rupees a USDT amount is worth in India, multiply by the exchange's
        USDT price; to find how many USDT a rupee amount buys, divide by that price — the
        calculator at the top of this page does both. Remember that selling USDT back to
        rupees is a crypto transfer: 1% TDS and tax on any gain can apply, as our{" "}
        <Link to="/blog/crypto-tax-india-30-percent-1-percent-tds" className="text-[#C8F169] hover:underline">
          crypto tax guide for India
        </Link>{" "}
        explains. If you are new to buying crypto with rupees, start with our step-by-step
        guide on{" "}
        <Link to="/blog/how-to-buy-your-first-bitcoin-in-india" className="text-[#C8F169] hover:underline">
          how to buy your first Bitcoin in India safely
        </Link>
        .
      </p>

      <h2 className="text-2xl font-bold text-white mt-10">USDT price in India: common questions</h2>
      <div className="text-zinc-400 mt-3 space-y-4 leading-relaxed">
        <p>
          <strong className="text-zinc-200">What is 1 USDT in INR?</strong> There is no
          fixed rate. One USDT is designed to equal one US dollar, so its rupee value is
          the USD/INR rate plus the India premium — for example, ₹100.18 when the dollar
          was ₹94.64 on 5 November 2026. Check the live price on your exchange and run it
          through the calculator above to see the premium you would pay.
        </p>
        <p>
          <strong className="text-zinc-200">
            Why is the USDT price in India higher than the dollar rate?
          </strong>{" "}
          Demand for USDT in India outruns the supply that reaches Indian exchanges, and
          the 1% TDS, 30% gains tax and cautious banking channels keep that supply tight.
          Buyers competing for a limited pool of tokens push the rupee price above what
          the dollar exchange rate implies.
        </p>
        <p>
          <strong className="text-zinc-200">How do I convert USDT to INR?</strong> Sell
          the USDT for rupees on an FIU-registered Indian exchange, then withdraw the
          rupees to your own bank account. Expect the exchange's trading fee, possible 1%
          TDS on the transfer, and tax on any gain. Never convert through strangers in
          private chats offering a better rate — that is a common scam pattern covered in
          our{" "}
          <Link to="/blog/7-common-crypto-scams-targeting-indians" className="text-[#C8F169] hover:underline">
            guide to common crypto scams targeting Indians
          </Link>
          .
        </p>
      </div>

      <div className="card-base p-5 mt-12 text-sm text-zinc-400 leading-relaxed">
        <strong className="text-zinc-200">Educational content only.</strong> This calculator
        explains a market price gap; it is not financial advice and does not recommend any
        coin, exchange, trade or investment. It uses only the numbers you type — it does not
        fetch live prices, and it does not include exchange fees, spreads, TDS or taxes.
        Crypto markets are volatile — never invest money you can't afford to lose.
      </div>
    </section>
  );
}
