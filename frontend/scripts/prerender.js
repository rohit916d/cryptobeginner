/*
 * Build-time prerendering for cryptobeginner.in
 *
 * Why: the app is a client-rendered SPA, so crawlers and the AdSense
 * reviewer (which do not run JavaScript) saw an empty shell on every
 * page — the direct cause of the 2026-10-22 "Low-value content"
 * rejection. This script runs after `craco build` and writes real,
 * complete HTML (unique title, meta description, canonical, and the
 * full page content) for the homepage, the blog index, every blog
 * post, and the main static pages into the build output. The React
 * app still boots on top for real users (index.js uses root.render,
 * which replaces the prerendered markup).
 *
 * It never fails the build: on any error it logs loudly and exits 0
 * so a blog push can never take the site down.
 */
const fs = require("fs");
const path = require("path");

const FRONT = path.join(__dirname, "..");
const BUILD = path.join(FRONT, "build");
const ORIGIN = "https://cryptobeginner.in";

function esc(s) {
  return String(s == null ? "" : s)
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;");
}

function loadMarkdownLib() {
  const src = fs.readFileSync(path.join(FRONT, "src", "lib", "markdown.js"), "utf8");
  const factory = new Function(
    src.replace(/^export\s+/gm, "") + "; return { renderMarkdown, formatDate };"
  );
  return factory();
}

let yaml = null;
try {
  yaml = require("js-yaml");
} catch (e) {
  yaml = null;
}

function parsePost(raw) {
  const m = raw.match(/^---\n([\s\S]*?)\n---\n?([\s\S]*)$/);
  if (!m) return null;
  let fm = {};
  if (yaml) {
    fm = yaml.load(m[1]) || {};
  } else {
    // Minimal fallback for our known frontmatter shape.
    let curKey = null;
    for (const line of m[1].split("\n")) {
      const km = line.match(/^([a-z_]+):\s*(.*)$/);
      if (km) {
        curKey = km[1];
        fm[curKey] = km[2].replace(/^"|"$/g, "");
        if (curKey === "faqs") fm.faqs = [];
        continue;
      }
      const q = line.match(/^\s*-\s*question:\s*"?(.*?)"?\s*$/);
      if (q && Array.isArray(fm.faqs)) fm.faqs.push({ question: q[1], answer: "" });
      const a = line.match(/^\s*answer:\s*"?(.*?)"?\s*$/);
      if (a && Array.isArray(fm.faqs) && fm.faqs.length)
        fm.faqs[fm.faqs.length - 1].answer = a[1];
    }
  }
  return { fm, body: m[2] };
}

function findPostsDir() {
  const candidates = [
    path.join(FRONT, "..", "backend", "content", "blog"),
    path.join(FRONT, "backend", "content", "blog"),
    path.join(process.cwd(), "..", "backend", "content", "blog"),
  ];
  for (const c of candidates) if (fs.existsSync(c)) return c;
  return null;
}

function setTitle(html, title) {
  return html.replace(/<title>[\s\S]*?<\/title>/, `<title>${esc(title)}</title>`);
}
function setMeta(html, attrName, attrVal, content) {
  const re = new RegExp(`(<meta[^>]*${attrName}="${attrVal}"[^>]*?content=")[^"]*(")`, "s");
  if (re.test(html)) return html.replace(re, `$1${esc(content)}$2`);
  return html.replace("</head>", `<meta ${attrName}="${attrVal}" content="${esc(content)}" />\n</head>`);
}
function setCanonical(html, url) {
  const re = /(<link[^>]*rel="canonical"[^>]*?href=")[^"]*(")/s;
  if (re.test(html)) return html.replace(re, `$1${url}$2`);
  return html.replace("</head>", `<link rel="canonical" href="${url}" />\n</head>`);
}

function buildPage(tpl, opts) {
  let h = tpl;
  h = setTitle(h, opts.title);
  h = setMeta(h, "name", "description", opts.desc);
  h = setMeta(h, "property", "og:title", opts.title);
  h = setMeta(h, "property", "og:description", opts.desc);
  h = setMeta(h, "property", "og:url", opts.url);
  if (opts.robots) h = setMeta(h, "name", "robots", opts.robots);
  if (opts.ogType) h = setMeta(h, "property", "og:type", opts.ogType);
  if (opts.ogImage) h = setMeta(h, "property", "og:image", opts.ogImage);
  h = setCanonical(h, opts.url);
  if (opts.jsonLd) {
    // Template ships Organization/WebSite JSON-LD; page-level schema replaces
    // it so pages don't carry duplicate Organization blocks.
    h = h.replace(/<script type="application\/ld\+json">[\s\S]*?<\/script>\s*/, "");
    h = h.replace(
      "</head>",
      `<script type="application/ld+json">${opts.jsonLd}</script>\n</head>`
    );
  }
  const start = h.indexOf('<div id="root">');
  const end = h.lastIndexOf("</body>");
  if (start === -1 || end === -1 || end <= start) return h;
  const tail = h.slice(start, end);
  const tailScripts = (tail.match(/<script[^>]*src="[^"]+"[^>]*>\s*<\/script>/g) || []).join("\n");
  // Prerendered footer: trust-page links + author line must be in the HTML
  // crawlers receive (React footer only renders after JS).
  const footerHtml = `<footer class="max-w-6xl mx-auto px-4 sm:px-6 py-10 border-t border-white/5 text-sm text-zinc-500"><p>Crypto Beginner — beginner crypto guides for India, founded and edited by <a href="/about/" class="text-zinc-300">Rohit Prajapati</a>. Educational content only, not financial advice.</p><nav class="mt-4 flex flex-wrap gap-x-5 gap-y-2"><a href="/about/">About</a><a href="/editorial-policy/">Editorial Policy</a><a href="/corrections/">Corrections</a><a href="/affiliate-disclosure/">Affiliate Disclosure</a><a href="/disclaimer/">Disclaimer</a><a href="/privacy/">Privacy</a><a href="/terms/">Terms</a><a href="/contact/">Contact</a></nav></footer>`;
  h =
    h.slice(0, start) +
    `<div id="root">${opts.bodyHtml}${footerHtml}</div>\n` +
    (tailScripts ? tailScripts + "\n" : "") +
    h.slice(end);
  return h;
}

function writePage(tpl, routePath, opts) {
  const dir = path.join(BUILD, routePath);
  fs.mkdirSync(dir, { recursive: true });
  fs.writeFileSync(path.join(dir, "index.html"), buildPage(tpl, opts));
}

let appFormatDate = null;
function fmtDate(iso) {
  if (appFormatDate) {
    try {
      return appFormatDate(iso);
    } catch (e) {
      /* fall through */
    }
  }
  try {
    return new Date(iso).toLocaleDateString("en-IN", {
      day: "numeric",
      month: "short",
      year: "numeric",
    });
  } catch (e) {
    return "";
  }
}

function main() {
  const tplPath = path.join(BUILD, "index.html");
  if (!fs.existsSync(tplPath)) {
    console.error("[prerender] build/index.html missing — skipping");
    return;
  }
  const tpl = fs.readFileSync(tplPath, "utf8");
  const mdLib = loadMarkdownLib();
  const renderMarkdown = mdLib.renderMarkdown;
  appFormatDate = mdLib.formatDate || null;

  const postsDir = findPostsDir();
  const posts = [];
  if (postsDir) {
    for (const file of fs.readdirSync(postsDir)) {
      if (!file.endsWith(".md")) continue;
      const slug = file.replace(/\.md$/, "");
      const parsed = parsePost(fs.readFileSync(path.join(postsDir, file), "utf8"));
      if (!parsed || !parsed.fm.title) continue;
      posts.push({ slug, ...parsed });
    }
  } else {
    console.error("[prerender] WARNING: blog content dir not found — no post pages generated");
  }
  posts.sort((a, b) => new Date(b.fm.created_at || 0) - new Date(a.fm.created_at || 0));
  console.log(`[prerender] ${posts.length} posts found`);
  // Noindexed dated-news posts (92, 2026-12-15) stay live for direct/social
  // visits but must not be promoted in listing pages: homepage "Latest
  // guides", blog index and related-guides link only indexable evergreen
  // guides, so internal-link equity flows to pages Google should rank
  // (fix batch 22, 2026-12-21 — homepage was headlining noindexed news).
  const indexable = posts.filter((p) => !p.fm.noindex);

  const postLinks = (list) =>
    list
      .map(
        (p) =>
          `<li><a href="/blog/${p.slug}/">${esc(p.fm.title)}</a> — ${esc(p.fm.excerpt || "")}</li>`
      )
      .join("\n");

  const homePostCards = (list) =>
    list
      .map(
        (p) =>
          `<li><a href="/blog/${p.slug}/"><span class="guide-title">${esc(p.fm.title)}</span><span class="guide-excerpt">${esc(p.fm.excerpt || "")}</span></a></li>`
      )
      .join("\n");

  /* ---------------- Blog post pages ---------------- */
  for (const p of posts) {
    const url = `${ORIGIN}/blog/${p.slug}/`;
    const contentHtml = renderMarkdown(p.body);
    const faqs = Array.isArray(p.fm.faqs) ? p.fm.faqs : [];
    const faqHtml = faqs.length
      ? `<div class="mt-12"><h2 class="text-2xl font-bold text-white mb-4">Frequently asked questions</h2><div class="space-y-3">${faqs
          .map(
            (f) =>
              `<details class="card-base p-4"><summary class="cursor-pointer text-white font-medium">${esc(
                f.question
              )}</summary><p class="text-sm text-zinc-400 mt-3 leading-relaxed">${esc(f.answer)}</p></details>`
          )
          .join("")}</div></div>`
      : "";
    const related = indexable
      .filter((q) => q.slug !== p.slug && q.fm.category === p.fm.category)
      .slice(0, 3);
    const relatedHtml = related.length
      ? `<div class="mt-12"><h2 class="text-2xl font-bold text-white mb-5">Related guides</h2><ul>${postLinks(
          related
        )}</ul></div>`
      : "";
    const bodyHtml = `<article class="max-w-3xl mx-auto px-4 sm:px-6 py-14 md:py-20">
<p><a href="/blog" class="text-sm text-zinc-400">← Back to all guides</a></p>
<div class="text-xs font-bold uppercase tracking-[0.15em] text-[#C8F169]">${esc(p.fm.category || "")}</div>
<h1 class="mt-3 text-4xl md:text-5xl font-normal text-white tracking-tight leading-tight">${esc(p.fm.title)}</h1>
<div class="mt-4 flex flex-wrap items-center gap-4 text-xs text-zinc-500"><span>${esc(p.fm.read_time || "")} min read</span><span>By <a href="/about/" class="text-zinc-300 hover:text-[#C8F169]">Rohit Prajapati</a>, Founder &amp; Editor</span><span>Published ${esc(fmtDate(p.fm.created_at))}</span>${p.fm.updated_at && fmtDate(p.fm.updated_at) !== fmtDate(p.fm.created_at) ? `<span>Updated ${esc(fmtDate(p.fm.updated_at))}</span>` : ""}</div>
${
  p.fm.cover_image
    ? `<div class="mt-8 rounded-2xl overflow-hidden border border-white/5"><img src="${esc(p.fm.cover_image)}" alt="${esc(p.fm.title)}" class="w-full aspect-[16/9] object-cover" /></div>`
    : ""
}
<div class="prose-amber mt-10">${contentHtml}</div>
${faqHtml}
<div class="card-base p-6 mt-12"><div class="text-[11px] uppercase tracking-[0.15em] text-zinc-500 font-bold">Written by</div><div class="text-white font-semibold mt-0.5"><a href="/about/" class="hover:text-[#C8F169]">Rohit Prajapati</a></div><div class="text-xs text-zinc-500 mt-0.5">Founder &amp; Editor, Crypto Beginner</div><p class="text-sm text-zinc-400 mt-2 leading-relaxed">Rohit founded Crypto Beginner to explain crypto in plain language for Indian beginners. Every guide is researched and fact-checked by our editorial team under his direction before publishing. We never give financial advice, and we update articles when the facts change. See our <a href="/editorial-policy/">Editorial Policy</a> and <a href="/corrections/">Corrections Policy</a> for how we work.${p.fm.created_at ? ` This article was published on <span class="text-zinc-300">${esc(fmtDate(p.fm.created_at))}</span>.` : ""}</p></div>
${relatedHtml}
</article>`;
    const jsonLd = JSON.stringify({
      "@context": "https://schema.org",
      "@graph": [
        {
          "@type": "BlogPosting",
          headline: p.fm.title,
          description: p.fm.excerpt || "",
          author: { "@type": "Person", name: "Rohit Prajapati", jobTitle: "Founder & Editor", url: `${ORIGIN}/about/` },
          datePublished: p.fm.created_at || undefined,
          dateModified: p.fm.updated_at || p.fm.created_at || undefined,
          image: p.fm.cover_image ? ORIGIN + p.fm.cover_image : undefined,
          mainEntityOfPage: url,
        },
        ...(faqs.length
          ? [
              {
                "@type": "FAQPage",
                mainEntity: faqs.map((f) => ({
                  "@type": "Question",
                  name: f.question,
                  acceptedAnswer: { "@type": "Answer", text: f.answer },
                })),
              },
            ]
          : []),
      ],
    });
    writePage(tpl, path.join("blog", p.slug), {
      title: `${p.fm.title} — Crypto Beginner`,
      desc: p.fm.excerpt || "",
      url,
      bodyHtml,
      jsonLd,
      ogType: "article",
      ogImage: p.fm.cover_image ? ORIGIN + p.fm.cover_image : undefined,
      // Frontmatter `noindex: true` (dated-news tranche, 2026-12-15):
      // page stays live, links still followed, Google drops it from index.
      robots: p.fm.noindex ? "noindex,follow" : undefined,
    });
  }
  console.log("[prerender] post pages written");

  /* ---------------- Blog index ---------------- */
  writePage(tpl, "blog", {
    title: "Crypto Blog for Beginners in India — Crypto Beginner",
    desc: "Beginner-friendly crypto guides for India: Bitcoin, wallets, taxes, security, DeFi and scams — explained in simple language, with new guides every week.",
    url: `${ORIGIN}/blog/`,
    bodyHtml: `<main class="max-w-6xl mx-auto px-4 sm:px-6 py-14 md:py-20">
<h1 class="text-4xl md:text-5xl font-normal text-white tracking-tight">Crypto guides for beginners in India</h1>
<p class="mt-4 text-zinc-400">Original, educational guides on Bitcoin, blockchain, wallets, crypto taxes in India, security and scams — written in simple language. Educational content only, not financial advice.</p>
<ul class="mt-10 space-y-4">${postLinks(indexable)}</ul>
</main>`,
  });

  /* ---------------- Learn lessons ---------------- */
  const lessonsDir = postsDir ? path.join(path.dirname(postsDir), "lessons") : null;
  const lessons = [];
  if (lessonsDir && fs.existsSync(lessonsDir)) {
    for (const file of fs.readdirSync(lessonsDir)) {
      if (!file.endsWith(".md")) continue;
      const slug = file.replace(/\.md$/, "");
      const parsed = parsePost(fs.readFileSync(path.join(lessonsDir, file), "utf8"));
      if (!parsed || !parsed.fm.title) continue;
      lessons.push({ slug, ...parsed });
    }
  }
  lessons.sort((a, b) => (a.fm.order || 99) - (b.fm.order || 99));
  console.log(`[prerender] ${lessons.length} lessons found`);
  for (const l of lessons) {
    const url = `${ORIGIN}/learn/${l.slug}/`;
    const sameLevel = lessons.filter((q) => q.fm.level === l.fm.level);
    const idx = sameLevel.findIndex((q) => q.slug === l.slug);
    const next = idx >= 0 && idx < sameLevel.length - 1 ? sameLevel[idx + 1] : null;
    writePage(tpl, path.join("learn", l.slug), {
      title: `${l.fm.title} — Crypto Beginner`,
      desc: l.fm.summary || "",
      url,
      bodyHtml: `<article class="max-w-3xl mx-auto px-4 sm:px-6 py-14 md:py-20">
<p><a href="/learn" class="text-sm text-zinc-400">← Back to all lessons</a></p>
<div class="text-xs font-bold uppercase tracking-[0.15em] text-[#C8F169]">${esc(l.fm.level || "")} lesson</div>
<h1 class="mt-3 text-4xl md:text-5xl font-normal text-white tracking-tight leading-tight">${esc(l.fm.title)}</h1>
<div class="mt-4 flex flex-wrap items-center gap-4 text-xs text-zinc-500"><span>${esc(l.fm.read_time || "")} min read</span><span>By <a href="/about/" class="text-zinc-300 hover:text-[#C8F169]">Rohit Prajapati</a>, Founder &amp; Editor</span></div>
<div class="prose-amber mt-10">${renderMarkdown(l.body)}</div>
${
  next
    ? `<div class="mt-12"><h2 class="text-2xl font-bold text-white mb-4">Next lesson</h2><p><a href="/learn/${next.slug}/">${esc(next.fm.title)}</a> — ${esc(next.fm.summary || "")}</p></div>`
    : ""
}
</article>`,
      jsonLd: JSON.stringify({
        "@context": "https://schema.org",
        "@graph": [
          {
            "@type": "Article",
            headline: l.fm.title,
            description: l.fm.summary || "",
            author: { "@type": "Person", name: "Rohit Prajapati", jobTitle: "Founder & Editor", url: `${ORIGIN}/about/` },
            publisher: { "@type": "Organization", name: "Crypto Beginner", url: `${ORIGIN}/` },
            mainEntityOfPage: url,
            inLanguage: "en-IN",
          },
          ...(Array.isArray(l.fm.faqs) && l.fm.faqs.length
            ? [{
                "@type": "FAQPage",
                mainEntity: l.fm.faqs.map((f) => ({
                  "@type": "Question",
                  name: f.question,
                  acceptedAnswer: { "@type": "Answer", text: f.answer },
                })),
              }]
            : []),
        ],
      }),
      ogType: "article",
    });
  }
  if (lessons.length) {
    const levels = [...new Set(lessons.map((l) => l.fm.level || "beginner"))];
    const groups = levels
      .map(
        (lv) =>
          `<h2 class="text-2xl font-bold text-white mt-10 mb-4" style="text-transform:capitalize">${esc(lv)} track</h2><ul class="space-y-3">${lessons
            .filter((l) => (l.fm.level || "beginner") === lv)
            .map(
              (l) =>
                `<li><a href="/learn/${l.slug}/">${esc(l.fm.title)}</a> — ${esc(l.fm.summary || "")}</li>`
            )
            .join("")}</ul>`
      )
      .join("");
    writePage(tpl, "learn", {
      title: "Learn Crypto Step by Step — Crypto Beginner",
      desc: "Structured crypto learning paths for absolute beginners in India — beginner, intermediate and security tracks that build from zero to confident.",
      url: `${ORIGIN}/learn/`,
      bodyHtml: `<main class="max-w-3xl mx-auto px-4 sm:px-6 py-14 md:py-20">
<h1 class="text-4xl md:text-5xl font-normal text-white tracking-tight">Learn crypto, step by step</h1>
<p class="text-zinc-400 mt-4 leading-relaxed">Structured lessons for beginners in India — from what Bitcoin is, to wallets, security, taxes and DeFi. Free, in simple language, educational only.</p>
${groups}
</main>`,
    });
  }
  console.log("[prerender] lesson pages written");

  /* ---------------- Static pages ---------------- */
  const legal = {
    privacy: {
      title: "Privacy Policy",
      description: "How Crypto Beginner collects, uses, and protects your information.",
      sections: [
        ["What we collect", "We collect minimal data: page analytics, contact-form submissions you voluntarily provide, newsletter email addresses you voluntarily submit, and standard server logs. We do not sell user data."],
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
  for (const [slug, data] of Object.entries(legal)) {
    writePage(tpl, slug, {
      title: `${data.title} — Crypto Beginner`,
      desc: data.description,
      url: `${ORIGIN}/${slug}/`,
      bodyHtml: `<main class="max-w-3xl mx-auto px-4 sm:px-6 py-14 md:py-20"><h1 class="text-4xl md:text-5xl font-normal text-white tracking-tight">${esc(
        data.title
      )}</h1>${data.sections
        .map(
          (s) =>
            `<h2 class="text-xl font-bold text-white mt-8">${esc(s[0])}</h2><p class="text-zinc-400 mt-2 leading-relaxed">${esc(s[1])}</p>`
        )
        .join("")}</main>`,
    });
  }

  const statics = [
    {
      route: "about",
      title: "About Us — Crypto Beginner",
      desc: "Crypto Beginner is a free crypto education site for India: original, jargon-free guides on Bitcoin, wallets, taxes and security. Educational content only.",
      body: `<main class="max-w-3xl mx-auto px-4 sm:px-6 py-14 md:py-20">
<h1 class="text-4xl md:text-5xl font-normal text-white tracking-tight">About Crypto Beginner</h1>
<p class="text-zinc-400 mt-4 leading-relaxed">Crypto Beginner (cryptobeginner.in) is a free education website that explains cryptocurrency to complete beginners in India — in simple language, without jargon and without hype.</p>
<h2 class="text-xl font-bold text-white mt-8">Our mission</h2>
<p class="text-zinc-400 mt-2 leading-relaxed">Most crypto content in India is either trading hype or copied news. We publish original, carefully researched guides that answer one beginner question at a time: how Bitcoin and blockchains work, how wallets and seed phrases keep you safe, how India's 30% tax and 1% TDS rules work, and how to spot the scams that target new investors.</p>
<h2 class="text-xl font-bold text-white mt-8">What we publish</h2>
<p class="text-zinc-400 mt-2 leading-relaxed">Step-by-step beginner guides, a structured learning track, a plain-English crypto dictionary, a risk-free demo trading simulator, and new blog guides every week — all written by the Crypto Beginner Editorial Team.</p>
<h2 class="text-xl font-bold text-white mt-8">Our editorial standards</h2>
<p class="text-zinc-400 mt-2 leading-relaxed">Every article is 100% original, carries a clear educational disclaimer, and is reviewed against our quality checklist before publishing. We never publish price predictions, coin picks, or guaranteed-return claims. Nothing on this site is financial advice.</p>
<h2 class="text-xl font-bold text-white mt-8">Who runs Crypto Beginner</h2>
<p class="text-zinc-400 mt-2 leading-relaxed">Crypto Beginner is founded and edited by Rohit Prajapati, who started the site after watching people around him lose money to crypto scams and confusing, hype-driven advice. He directs the editorial team and reviews every guide before it is published. Read our <a href="/editorial-policy">Editorial Policy</a> to see how we research and fact-check our content.</p>
<h2 class="text-xl font-bold text-white mt-8">Contact</h2>
<p class="text-zinc-400 mt-2 leading-relaxed">Questions or corrections: hello@cryptobeginner.in — or use our <a href="/contact">contact page</a>.</p>
</main>`,
    },
    {
      route: "contact",
      title: "Contact Us — Crypto Beginner",
      desc: "Contact Crypto Beginner: questions, corrections and feedback about our beginner crypto guides for India.",
      body: `<main class="max-w-3xl mx-auto px-4 sm:px-6 py-14 md:py-20">
<h1 class="text-4xl md:text-5xl font-normal text-white tracking-tight">Contact us</h1>
<p class="text-zinc-400 mt-4 leading-relaxed">Have a question about one of our guides, spotted an error, or want to suggest a topic for Indian beginners? Email us at <strong>hello@cryptobeginner.in</strong>.</p>
<p class="text-zinc-400 mt-4 leading-relaxed">Please note: we are educators, not financial advisors — we cannot tell you what to buy or sell, and we will never ask for your seed phrase, passwords, or money. Anyone who does is a scammer.</p>
</main>`,
    },
    {
      route: "cookie-policy",
      title: "Cookie Policy — Crypto Beginner",
      desc: "How Crypto Beginner uses cookies: analytics and session continuity only, and how to disable them.",
      body: `<main class="max-w-3xl mx-auto px-4 sm:px-6 py-14 md:py-20">
<h1 class="text-4xl md:text-5xl font-normal text-white tracking-tight">Cookie Policy</h1>
<h2 class="text-xl font-bold text-white mt-8">What cookies we use</h2>
<p class="text-zinc-400 mt-2 leading-relaxed">We use first-party cookies for page analytics and session continuity — for example, remembering your progress in the demo trading simulator. We do not sell data collected through cookies.</p>
<h2 class="text-xl font-bold text-white mt-8">How to disable cookies</h2>
<p class="text-zinc-400 mt-2 leading-relaxed">You can disable cookies at any time in your browser settings. The site will still work; some convenience features may reset between visits.</p>
<h2 class="text-xl font-bold text-white mt-8">More information</h2>
<p class="text-zinc-400 mt-2 leading-relaxed">See our <a href="/privacy">Privacy Policy</a> for how we handle your information overall.</p>
</main>`,
    },
    {
      route: "dictionary",
      title: "Crypto Dictionary — Crypto Beginner",
      desc: "Plain-English definitions of crypto terms for Indian beginners: blockchain, wallet, seed phrase, DeFi, staking, gas fees and more.",
      body: `<main class="max-w-3xl mx-auto px-4 sm:px-6 py-14 md:py-20">
<h1 class="text-4xl md:text-5xl font-normal text-white tracking-tight">Crypto dictionary</h1>
<p class="text-zinc-400 mt-4 leading-relaxed">Every crypto term a beginner meets — blockchain, wallet, seed phrase, gas fees, staking, DeFi — defined in plain English with India context. For full explanations, read our beginner guides:</p>
<ul class="mt-6 space-y-3">${postLinks(posts.slice(0, 8))}</ul>
</main>`,
    },
    {
      route: "recommended",
      title: "Recommended Platforms — Crypto Beginner",
      desc: "Platforms the Crypto Beginner team suggests for Indian beginners, with clear affiliate disclosure. Educational information only, not financial advice.",
      body: `<main class="max-w-3xl mx-auto px-4 sm:px-6 py-14 md:py-20">
<h1 class="text-4xl md:text-5xl font-normal text-white tracking-tight">Recommended platforms</h1>
<p class="text-zinc-400 mt-4 leading-relaxed">These are services we suggest for Indian beginners based on our own criteria — ease of use, INR support, and safety features. Listings on this page may include referral (affiliate) links, which means we may earn a commission at no extra cost to you; this is disclosed here and on the page itself. Inclusion is not financial advice — always do your own research and read our <a href="/disclaimer">disclaimer</a>.</p>
</main>`,
    },
    {
      route: "demo-trading",
      title: "Demo Trading Simulator — Crypto Beginner",
      desc: "Practice crypto trading with virtual money in our free demo simulator. Learn orders, portfolios and risk without risking real rupees.",
      body: `<main class="max-w-3xl mx-auto px-4 sm:px-6 py-14 md:py-20">
<h1 class="text-4xl md:text-5xl font-normal text-white tracking-tight">Demo trading simulator</h1>
<p class="text-zinc-400 mt-4 leading-relaxed">Practice buying and selling crypto with virtual money before you risk a single real rupee. Learn how market and limit orders work, watch your virtual portfolio move, and build confidence safely. The simulator runs in your browser — enable JavaScript to use it.</p>
<p class="text-zinc-400 mt-4 leading-relaxed">New to the basics? Start with our <a href="/blog">beginner guides</a>.</p>
</main>`,
    },
  ];
  for (const s of statics) {
    writePage(tpl, s.route, {
      title: s.title,
      desc: s.desc,
      url: `${ORIGIN}/${s.route}/`,
      bodyHtml: s.body,
    });
  }
  console.log("[prerender] static pages written");

  /* ---------------- Tools: USDT premium calculator ---------------- */
  writePage(tpl, "tools/usdt-premium-calculator", {
    title: "USDT Premium Calculator India — Check the Real Cost — Crypto Beginner",
    desc: "Free USDT premium calculator for India: enter the exchange USDT price and today's USD/INR rate to see the premium % and extra rupees you pay.",
    url: `${ORIGIN}/tools/usdt-premium-calculator/`,
    jsonLd: JSON.stringify({
      "@context": "https://schema.org",
      "@graph": [
        {
          "@type": "WebApplication",
          name: "USDT Premium Calculator India",
          url: `${ORIGIN}/tools/usdt-premium-calculator/`,
          applicationCategory: "FinanceApplication",
          operatingSystem: "Any",
          offers: { "@type": "Offer", price: "0", priceCurrency: "INR" },
          description:
            "Free calculator that shows the USDT premium in India from the exchange USDT price and the USD/INR rate, plus the extra rupees the premium adds to a purchase.",
          publisher: { "@type": "Organization", name: "Crypto Beginner", url: `${ORIGIN}/` },
        },
        {
          "@type": "FAQPage",
          mainEntity: [
            {
              "@type": "Question",
              name: "How do I calculate the USDT premium in India?",
              acceptedAnswer: {
                "@type": "Answer",
                text: "Divide the USDT price in rupees on your exchange by the USD/INR rate, subtract 1, and multiply by 100. If USDT costs ₹100.18 and a dollar costs ₹94.64, the premium is about 5.85%.",
              },
            },
            {
              "@type": "Question",
              name: "Why does USDT cost more in India than a dollar?",
              acceptedAnswer: {
                "@type": "Answer",
                text: "Demand for USDT in India outruns the supply that reaches Indian exchanges. A 1% TDS on transfers, a 30% tax on gains and cautious banking channels keep supply tight, so buyers pay more rupees per token than the dollar rate implies.",
              },
            },
            {
              "@type": "Question",
              name: "What is 1 USDT in INR?",
              acceptedAnswer: {
                "@type": "Answer",
                text: "There is no fixed rate. One USDT is designed to equal one US dollar, so its rupee value is the USD/INR rate plus the India premium — for example, ₹100.18 when the dollar was ₹94.64 on 5 November 2026. The USDT price in India is a market price on Indian exchanges, not an official exchange rate.",
              },
            },
            {
              "@type": "Question",
              name: "How do I convert USDT to INR in India?",
              acceptedAnswer: {
                "@type": "Answer",
                text: "Sell the USDT for rupees on an FIU-registered Indian exchange, then withdraw the rupees to your own bank account. Expect the exchange trading fee, possible 1% TDS on the transfer, and 30% tax on any gain. Never convert through strangers in private chats offering a better rate.",
              },
            },
            {
              "@type": "Question",
              name: "What USDT premium is normal in India?",
              acceptedAnswer: {
                "@type": "Answer",
                text: "Through July–October 2026 the premium mostly sat between about 2.5% and 7%. It was 5.97% on 5 November 2026 and spiked to +12.85% on 25 November 2026, so low single digits are unremarkable and double digits mean supply is under strain.",
              },
            },
          ],
        },
      ],
    }),
    bodyHtml: `<main class="max-w-3xl mx-auto px-4 sm:px-6 py-14 md:py-20">
<h1 class="text-4xl md:text-5xl font-normal text-white tracking-tight">USDT Premium Calculator for India</h1>
<p class="text-zinc-400 mt-4 leading-relaxed">One USDT is designed to be worth one US dollar — but in India it usually costs more rupees than a dollar does. That gap is the <strong>USDT premium</strong>. Enter the USDT price on your exchange and today's USD/INR rate in the calculator on this page (JavaScript required) to see the premium percentage, your effective cost per dollar, and how much extra the premium takes out of a purchase.</p>
<h2 class="text-2xl font-bold text-white mt-10">How the calculation works</h2>
<p class="text-zinc-400 mt-3 leading-relaxed">The formula is simple: <strong>premium % = (USDT price ÷ USD/INR rate − 1) × 100</strong>. Worked example from 5 November 2026: USDT cost ₹100.18 on Indian exchanges while the dollar reference rate was ₹94.64, so the premium was (100.18 ÷ 94.64 − 1) × 100 ≈ 5.85% — an extra ₹5.54 for every USDT, before exchange fees or taxes. Spending ₹10,000 at that price bought about 99.82 USDT instead of the roughly 105.66 USDT the same money would buy at the dollar rate.</p>
<h2 class="text-2xl font-bold text-white mt-10">Why India has a USDT premium</h2>
<p class="text-zinc-400 mt-3 leading-relaxed">India buys more crypto than it sells, so demand for USDT consistently outruns the supply that reaches Indian exchanges. Three structural factors keep supply tight: a 1% tax deducted at source (TDS) on crypto transfers, a 30% tax on crypto gains, and cautious banking channels for crypto businesses. Enforcement actions that squeeze supply have pushed the premium past 8.5% within a weekend, it stretched to +12.85% on 25 November 2026, and it cooled to about +5.3% by 24 December 2026. (Tax note: crypto tax rules can change — the 30% rate and 1% TDS described here were current as of September 2026. Verify the latest rules before filing.) Read the full story in our guide: <a href="/blog/usdt-premium-india-guide/">Why USDT Costs More in India: The Premium Explained</a>.</p>
<h2 class="text-2xl font-bold text-white mt-10">What range is normal?</h2>
<p class="text-zinc-400 mt-3 leading-relaxed">There is no official "normal", but documented 2026 readings give a sense of scale: through July–October 2026 the premium mostly sat between about 2.5% and 7% (30-day average near 5%), it was 5.97% on 5 November 2026, it spiked to +12.85% on 25 November 2026, and it cooled to about +5.3% by 24 December 2026 (about ₹97.81 per USDT against a ₹92.85 dollar reference). Low single digits are unremarkable for India; double digits mean supply is under real strain. The premium also works in reverse when you sell — if it shrinks between your buy and sell, part of your return disappears even if USDT stays at $1 globally.</p>
<h2 class="text-2xl font-bold text-white mt-10">Red flags to watch for</h2>
<p class="text-zinc-400 mt-3 leading-relaxed">If every exchange shows a 6% premium and someone offers you USDT at the dollar rate or below, it is almost certainly a scam or a frozen-funds trap. Informal routes that promise to "avoid" the premium run into India's foreign-exchange rules (FEMA and the Liberalised Remittance Scheme), and offshore buying does not remove Indian tax on gains. Prices also differ between platforms by a rupee or more, so compare two or three FIU-registered exchanges before judging the premium.</p>
<h2 class="text-2xl font-bold text-white mt-10">USDT to INR: what the rate actually means</h2>
<p class="text-zinc-400 mt-3 leading-relaxed">When people search "usdt to inr" or "usdt price in india", the number they find is not an official exchange rate — it is the market price of one USDT in rupees on Indian exchanges, and it moves through the day. It has two parts: the <strong>USD/INR rate</strong> (what one real dollar costs in rupees) plus the <strong>India premium</strong>. If the dollar is ₹94.64 and USDT trades at ₹100.18, the USDT-to-INR rate is ₹100.18, but only ₹94.64 of that is the dollar — the other ₹5.54 is the premium. To find how many rupees a USDT amount is worth in India, multiply by the exchange's USDT price; to find how many USDT a rupee amount buys, divide by that price. Selling USDT back to rupees is a crypto transfer, so 1% TDS and tax on any gain can apply — see our <a href="/blog/crypto-tax-india-30-percent-1-percent-tds/">crypto tax guide for India</a>. New to buying crypto with rupees? Start with <a href="/blog/how-to-buy-your-first-bitcoin-in-india/">how to buy your first Bitcoin in India safely</a>.</p>
<h2 class="text-2xl font-bold text-white mt-10">USDT price in India: common questions</h2>
<p class="text-zinc-400 mt-3 leading-relaxed"><strong>What is 1 USDT in INR?</strong> There is no fixed rate. One USDT is designed to equal one US dollar, so its rupee value is the USD/INR rate plus the India premium — ₹100.18 when the dollar was ₹94.64 on 5 November 2026. Check the live price on your exchange and run it through the calculator on this page to see the premium you would pay.</p>
<p class="text-zinc-400 mt-3 leading-relaxed"><strong>Why is the USDT price in India higher than the dollar rate?</strong> Demand for USDT in India outruns the supply that reaches Indian exchanges, and the 1% TDS, 30% gains tax and cautious banking channels keep that supply tight, so buyers pay more rupees per token than the dollar rate implies.</p>
<p class="text-zinc-400 mt-3 leading-relaxed"><strong>How do I convert USDT to INR?</strong> Sell the USDT for rupees on an FIU-registered Indian exchange, then withdraw the rupees to your own bank account. Expect the trading fee, possible 1% TDS, and tax on any gain. Never convert through strangers in private chats offering a better rate — that is a common scam pattern covered in our <a href="/blog/7-common-crypto-scams-targeting-indians/">guide to common crypto scams targeting Indians</a>.</p>
<p class="text-zinc-500 mt-10 text-sm leading-relaxed"><strong>Educational content only.</strong> This calculator explains a market price gap; it is not financial advice and does not recommend any coin, exchange, trade or investment. It uses only the numbers you type — it does not fetch live prices, and it does not include exchange fees, spreads, TDS or taxes. Crypto markets are volatile — never invest money you can't afford to lose.</p>
</main>`,
  });
  console.log("[prerender] USDT premium calculator written");

  /* ---------------- Homepage ---------------- */
  const homeBody = `<main class="max-w-6xl mx-auto px-4 sm:px-6 py-10 md:py-16">
<section class="hero-shell">
<span class="hero-chip"><span class="dot"></span> Free crypto education · Made for India</span>
<h1 class="text-4xl md:text-6xl font-normal text-white tracking-tight leading-tight" style="margin-top:1.25rem">Crypto Beginner — <span class="brand-grad-text">Crypto for Beginners in India</span></h1>
<p class="mt-5 text-lg text-zinc-300 leading-relaxed" style="max-width:44rem">Crypto Beginner is India's free crypto guide for beginners. Learn how Bitcoin and blockchain work, how to use wallets safely, how India's crypto tax rules (30% tax + 1% TDS) apply to you, and how to spot scams — in simple language, with no hype and no financial advice.</p>
<div class="mt-8" style="display:flex;flex-wrap:wrap;gap:0.75rem">
<a href="/learn" class="btn-primary" style="display:inline-flex;align-items:center;text-decoration:none">Start learning free →</a>
<a href="/blog" class="btn-secondary" style="display:inline-flex;align-items:center;text-decoration:none">Read the latest guides</a>
</div>
<div class="stat-band" style="margin-top:2rem">
<div class="stat-item"><span class="stat-num">130+</span><span class="stat-label">Beginner guides</span></div>
<div class="stat-item"><span class="stat-num teal">31</span><span class="stat-label">Structured lessons</span></div>
<div class="stat-item"><span class="stat-num gold">3</span><span class="stat-label">Learning tracks</span></div>
<div class="stat-item"><span class="stat-num">100%</span><span class="stat-label">Free, no paywall</span></div>
</div>
</section>
<nav class="quick-links" style="margin-top:1.75rem" aria-label="Explore">
<a href="/learn">Learn step by step</a>
<a href="/blog">Latest guides</a>
<a href="/dictionary">Crypto dictionary</a>
<a href="/demo-trading">Demo trading simulator</a>
<a href="/recommended">Recommended platforms</a>
<a href="/about">About us</a>
</nav>
<section style="margin-top:2.5rem">
<h2 class="text-2xl md:text-3xl font-bold text-white mb-4">Crypto for Beginners in India — Start Learning From Zero</h2>
<p class="text-zinc-400 leading-relaxed">Crypto Beginner (cryptobeginner.in) is a free learning site made for India. If you are a complete crypto beginner, start with the basics — what cryptocurrency is, how Bitcoin and blockchain work, and how wallets keep your coins safe — then learn India's crypto rules: 30% tax, 1% TDS, FIU-registered exchanges and scam safety. Every guide is written for beginners, in simple language, with no hype and no financial advice.</p>
<p class="text-zinc-400 leading-relaxed" style="margin-top:0.75rem">Start here: <a href="/blog/2026-crypto-beginner-checklist-15-things-before-investing/">2026 Crypto Beginner Checklist</a> · <a href="/blog/how-to-buy-your-first-bitcoin-in-india/">How to Buy Your First Bitcoin in India</a> · <a href="/blog/7-common-crypto-scams-targeting-indians/">7 Common Crypto Scams in India</a> · <a href="/blog/crypto-tax-india-30-percent-1-percent-tds/">Crypto Tax in India: 30% + 1% TDS</a> · <a href="/blog/usdt-premium-india-guide/">Why USDT Costs More in India</a> · <a href="/blog/can-you-set-off-crypto-losses-india-guide/">Can You Set Off Crypto Losses?</a> · <a href="/blog/coindcx-inr-withdrawal-delays-india-guide/">CoinDCX Withdrawal Delays Explained</a> · <a href="/learn/">Learn crypto step by step</a></p>
</section>
<h2 class="text-2xl md:text-3xl font-bold text-white mt-14 mb-5">Latest guides</h2>
<ul class="guide-list">${homePostCards(indexable.slice(0, 12))}</ul>
<p class="mt-10 text-sm text-zinc-500">Educational content only. This is not financial advice. Crypto markets are volatile — never invest money you can't afford to lose.</p>
</main>`;
  fs.writeFileSync(
    tplPath,
    buildPage(tpl, {
      title: "Crypto Beginner — Crypto for Beginners in India",
      desc: "India's free crypto beginner guide: learn Bitcoin, blockchain, wallets, crypto tax (30% + 1% TDS) and scam safety in simple language. No hype, no financial advice.",
      url: `${ORIGIN}/`,
      bodyHtml: homeBody,
      jsonLd: JSON.stringify({
        "@context": "https://schema.org",
        "@graph": [
          {
            "@type": "Organization",
            name: "Crypto Beginner",
            url: `${ORIGIN}/`,
            logo: `${ORIGIN}/cryptobeginner-icon.png`,
            founder: { "@type": "Person", name: "Rohit Prajapati", jobTitle: "Founder & Editor", url: `${ORIGIN}/about/` },
            sameAs: [
              "https://www.instagram.com/cryptobeginner.in/",
              "https://www.threads.com/@cryptobeginner.in",
              "https://x.com/Cryptobegin_ner",
            ],
          },
          {
            "@type": "WebSite",
            name: "Crypto Beginner",
            url: `${ORIGIN}/`,
            description:
              "India's free crypto beginner guide: learn Bitcoin, blockchain, wallets, crypto tax (30% + 1% TDS) and scam safety in simple language. No hype, no financial advice.",
            publisher: { "@type": "Organization", name: "Crypto Beginner", url: `${ORIGIN}/` },
          },
        ],
      }),
    })
  );
  console.log("[prerender] homepage written");

  /* ---------------- 404 page + routes manifest ----------------
   * The Pages SPA fallback (/* /index.html 200) makes every unknown URL
   * a soft-404 (200 + homepage). The worker fixes that: it reads
   * /routes-manifest.json (every real file + prerendered route + the
   * client-only SPA routes below) and returns this 404 page with a real
   * 404 status for anything else. Keep SPA_ROUTES in sync with
   * src/App.js routes that have no prerendered file. */
  const SPA_ROUTES = ["/admin", "/real-trading"];
  fs.writeFileSync(
    path.join(BUILD, "404.html"),
    buildPage(tpl, {
      title: "Page Not Found — Crypto Beginner",
      desc: "This page does not exist on Crypto Beginner. Browse our beginner crypto guides for India instead.",
      url: `${ORIGIN}/404.html`,
      bodyHtml: `<main class="max-w-3xl mx-auto px-4 sm:px-6 py-14 md:py-20">
<h1 class="text-4xl md:text-5xl font-normal text-white tracking-tight">404 — Page not found</h1>
<p class="text-zinc-400 mt-4 leading-relaxed">The page you are looking for does not exist or may have moved. Start from our <a href="/blog">beginner guides</a> or <a href="/">homepage</a> instead.</p>
<p class="text-zinc-500 mt-6 text-sm">Educational content only. This is not financial advice.</p>
</main>`,
    })
  );
  const manifestFiles = [];
  const manifestRoutes = [];
  (function walk(dir) {
    for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
      const full = path.join(dir, entry.name);
      if (entry.isDirectory()) {
        if (fs.existsSync(path.join(full, "index.html"))) {
          manifestRoutes.push("/" + path.relative(BUILD, full).split(path.sep).join("/"));
        }
        walk(full);
      } else if (!["_worker.js", "_redirects", "_headers", "_routes.json"].includes(entry.name)) {
        manifestFiles.push("/" + path.relative(BUILD, full).split(path.sep).join("/"));
      }
    }
  })(BUILD);
  manifestRoutes.push("/");
  manifestFiles.push("/routes-manifest.json");
  fs.writeFileSync(
    path.join(BUILD, "routes-manifest.json"),
    JSON.stringify({ files: manifestFiles, routes: manifestRoutes, spaRoutes: SPA_ROUTES })
  );
  console.log(
    `[prerender] 404 + manifest written (${manifestFiles.length} files, ${manifestRoutes.length} routes)`
  );
  console.log("[prerender] DONE");
}

try {
  main();
} catch (e) {
  console.error("[prerender] FAILED (build continues):", e && e.stack ? e.stack : e);
}
