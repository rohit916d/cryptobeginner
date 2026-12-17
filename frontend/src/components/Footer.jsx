import { Link } from "react-router-dom";
import { X as XIcon, Instagram, AtSign, ArrowUpRight } from "lucide-react";
import NewsletterSignup from "./NewsletterSignup";

export default function Footer() {
  return (
    <footer data-testid="footer" className="relative mt-24 bg-[#0B0E14]">
      <div className="gold-divider" />
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-14">
        <div className="mb-10 max-w-md">
          <NewsletterSignup compact />
        </div>
        <div className="grid grid-cols-2 md:grid-cols-4 gap-8">
          <div className="col-span-2">
            <Link to="/" className="flex items-center gap-2 mb-4 group w-fit">
              <div className="w-8 h-8 rounded-lg bg-gradient-to-br from-[#D9FF8A] via-[#C8F169] to-[#5EEAD4] flex items-center justify-center shadow-[0_0_18px_rgba(200,241,105,0.3)]">
                <span className="text-[#0B0E14] font-black text-sm">C</span>
              </div>
              <span className="font-bold text-white">Crypto Beginner</span>
            </Link>
            <p className="text-sm text-zinc-400 max-w-sm leading-relaxed">
              Beginner-friendly crypto education. Learn the basics safely, without hype, predictions, or financial advice.
            </p>
            <div className="mt-5 flex flex-wrap items-center gap-x-5 gap-y-3">
              <a
                href="https://twitter.com/Cryptobegin_ner"
                target="_blank"
                rel="noopener noreferrer"
                data-testid="footer-social-x"
                className="inline-flex items-center gap-2 text-xs font-mono uppercase tracking-wider text-zinc-500 hover:text-[#C8F169] transition-colors group"
              >
                <span className="w-8 h-8 rounded-lg border border-white/10 bg-white/[0.02] flex items-center justify-center group-hover:border-[#C8F169]/40 transition-colors">
                  <XIcon size={14} />
                </span>
                @Cryptobegin_ner
              </a>
              <a
                href="https://www.instagram.com/cryptobeginner.in"
                target="_blank"
                rel="noopener noreferrer"
                data-testid="footer-social-instagram"
                className="inline-flex items-center gap-2 text-xs font-mono uppercase tracking-wider text-zinc-500 hover:text-[#C8F169] transition-colors group"
              >
                <span className="w-8 h-8 rounded-lg border border-white/10 bg-white/[0.02] flex items-center justify-center group-hover:border-[#C8F169]/40 transition-colors">
                  <Instagram size={14} />
                </span>
                @cryptobeginner.in
              </a>
              <a
                href="https://www.threads.com/@cryptobeginner.in"
                target="_blank"
                rel="noopener noreferrer"
                data-testid="footer-social-threads"
                className="inline-flex items-center gap-2 text-xs font-mono uppercase tracking-wider text-zinc-500 hover:text-[#C8F169] transition-colors group"
              >
                <span className="w-8 h-8 rounded-lg border border-white/10 bg-white/[0.02] flex items-center justify-center group-hover:border-[#C8F169]/40 transition-colors">
                  <AtSign size={14} />
                </span>
                @cryptobeginner.in
              </a>
            </div>
            <p className="mt-6 text-xs text-zinc-400">
              © {new Date().getFullYear()} Crypto Beginner · cryptobeginner.in · Educational content only — not financial advice.
            </p>
          </div>

          <div>
            <h3 className="label-eyebrow mb-3">Learn</h3>
            <ul className="space-y-2.5 text-sm text-zinc-400">
              <li><Link to="/learn" className="hover:text-[#C8F169] transition-colors inline-flex items-center gap-1 group">Learning Center <ArrowUpRight size={12} className="opacity-0 group-hover:opacity-100 transition-opacity" /></Link></li>
              <li><Link to="/dictionary" className="hover:text-[#C8F169] transition-colors">Crypto Dictionary</Link></li>
              <li><Link to="/recommended" className="hover:text-[#C8F169] transition-colors">Recommended Exchanges</Link></li>
              <li><Link to="/tools/usdt-premium-calculator" className="hover:text-[#C8F169] transition-colors">USDT Premium Calculator</Link></li>
              <li><Link to="/blog" className="hover:text-[#C8F169] transition-colors">Blog</Link></li>
            </ul>
          </div>

          <div>
            <h3 className="label-eyebrow mb-3">Company</h3>
            <ul className="space-y-2.5 text-sm text-zinc-400">
              <li><Link to="/about" className="hover:text-[#C8F169] transition-colors">About Us</Link></li>
              <li><Link to="/contact" className="hover:text-[#C8F169] transition-colors">Contact</Link></li>
              <li><Link to="/privacy" className="hover:text-[#C8F169] transition-colors">Privacy Policy</Link></li>
              <li><Link to="/terms" className="hover:text-[#C8F169] transition-colors">Terms & Conditions</Link></li>
              <li><Link to="/cookie-policy" className="hover:text-[#C8F169] transition-colors">Cookie Policy</Link></li>
              <li><Link to="/disclaimer" className="hover:text-[#C8F169] transition-colors">Disclaimer</Link></li>
              <li><Link to="/editorial-policy" className="hover:text-[#C8F169] transition-colors">Editorial Policy</Link></li>
              <li><Link to="/corrections" className="hover:text-[#C8F169] transition-colors">Corrections Policy</Link></li>
              <li><Link to="/affiliate-disclosure" className="hover:text-[#C8F169] transition-colors">Affiliate Disclosure</Link></li>
            </ul>
          </div>
        </div>
      </div>
    </footer>
  );
}
