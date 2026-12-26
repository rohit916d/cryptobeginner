// cryptobeginner.in Pages worker (recreated 2026-12-20 after wipe;
// behavior matched to the live deployment verified the same day).
// - www -> apex 301
// - /api/* and /sitemap.xml proxied to the Render backend
// - unknown paths return the prerendered 404 page with a real 404 status
//   (gated by /routes-manifest.json; fails open to the asset server)
// - SPA routes (/admin, /real-trading) serve /index.html
// - security headers on asset responses; immutable cache for /static/*

const BACKEND = "https://cryptobeginner-backend.onrender.com";

const SECURITY_HEADERS = {
  "Content-Security-Policy":
    "default-src 'self'; script-src 'self' https://www.googletagmanager.com https://www.google-analytics.com https://assets.emergent.sh https://s3.tradingview.com https://s.tradingview.com https://pagead2.googlesyndication.com https://googleads.g.doubleclick.net https://www.googletagservices.com https://adservice.google.com; style-src 'self' 'unsafe-inline' https://fonts.googleapis.com https://api.fontshare.com; font-src 'self' data: https://fonts.gstatic.com https://api.fontshare.com https://cdn.fontshare.com; img-src 'self' data: https: blob:; connect-src 'self' https://cryptobeginner-backend.onrender.com https://api.coingecko.com https://newsdata.io https://www.google-analytics.com https://analytics.google.com https://pagead2.googlesyndication.com https://*.adtrafficquality.google wss://stream.binance.com wss://stream.binance.com:9443; frame-src https://s.tradingview.com https://www.tradingview.com https://thirdweb.com https://googleads.g.doubleclick.net https://tpc.googlesyndication.com; frame-ancestors 'none'; object-src 'none'; base-uri 'self'; form-action 'self'",
  "Cross-Origin-Opener-Policy": "same-origin",
  "Permissions-Policy": "camera=(), microphone=(), geolocation=()",
  "Referrer-Policy": "strict-origin-when-cross-origin",
  "X-Content-Type-Options": "nosniff",
  "X-Frame-Options": "SAMEORIGIN",
  "Access-Control-Allow-Origin": "*",
};

// Fix batch 23 (2026-12-23): 28 sitemap URLs returned 404 (DB-only duplicate-variant
// posts/lessons not in repo, so never prerendered; worker gate 404s them).
// 301 each to its closest live canonical page to stop sitemap 404s and consolidate duplicates.
const REDIRECTS = {
  "/learn/crypto-token-standards-explained": "/learn/what-are-crypto-altcoins/",
  "/learn/crypto-sim-swap-attacks": "/learn/crypto-security-best-practices/",
  "/learn/crypto-block-explorers-explained": "/learn/what-is-blockchain/",
  "/learn/crypto-consensus-mechanisms-explained": "/blog/proof-of-work-vs-proof-of-stake-india-guide/",
  "/learn/crypto-honey-pots-explained": "/learn/crypto-scams/",
  "/learn/crypto-taxes-in-india-explained": "/blog/crypto-tax-india-30-percent-1-percent-tds/",
  "/learn/crypto-tokenomics-explained": "/learn/what-are-crypto-altcoins/",
  "/blog/what-is-crypto-proof-of-stake-simple-guide": "/blog/proof-of-work-vs-proof-of-stake-india-guide/",
  "/blog/what-is-crypto-gas-fees-transaction-costs-explained": "/blog/what-is-gas-fee-in-crypto-fees-explained-simply/",
  "/blog/what-is-crypto-slippage-why-your-trade-price-changes": "/blog/what-is-crypto-slippage-a-beginner-s-guide/",
  "/blog/what-is-dusting-attack-in-crypto-small-coin-scams-explained": "/blog/what-is-a-dusting-attack-india-guide/",
  "/blog/what-is-a-testnet-practice-crypto-without-real-money": "/blog/what-is-a-crypto-testnet-safe-practice-networks-explained/",
  "/blog/what-is-a-crypto-memo-or-tag-the-missing-label": "/blog/what-is-a-crypto-wallet-address-a-beginner-s-guide/",
  "/blog/what-is-crypto-liquidity-market-depth-explained": "/blog/what-is-crypto-liquidity-a-beginner-s-guide/",
  "/blog/what-is-gas-fee-in-crypto-transaction-costs-explained": "/blog/what-is-gas-fee-in-crypto-fees-explained-simply/",
  "/blog/what-is-crypto-public-key-cryptography-explained": "/blog/what-is-a-public-key-india-guide/",
  "/blog/what-is-crypto-slippage-price-impact-explained": "/blog/what-is-crypto-slippage-a-beginner-s-guide/",
  "/blog/what-is-crypto-dollar-cost-averaging-a-simple-guide": "/blog/crypto-sip-rupee-cost-averaging-bitcoin-india/",
  "/blog/what-is-a-crypto-paper-wallet-offline-storage-explained": "/blog/what-is-a-paper-wallet-india-guide/",
  "/blog/what-is-crypto-seed-phrase-backup-recovery-explained": "/blog/what-is-a-crypto-seed-phrase-backup-recovery-explained/",
  "/blog/what-is-crypto-liquidation-margin-calls-explained": "/blog/crypto-liquidation-cascade-explained-india-guide/",
  "/blog/what-is-crypto-staking-earning-rewards-explained-simply": "/blog/what-is-crypto-staking-earning-rewards-explained/",
  "/blog/what-is-a-crypto-gas-fee-transaction-costs-explained": "/blog/what-is-gas-fee-in-crypto-fees-explained-simply/",
  "/blog/what-is-a-crypto-cold-wallet-the-offline-storage-guide": "/blog/what-is-a-crypto-hot-wallet-vs-cold-wallet/",
  "/blog/what-is-crypto-slippage-price-shifts-explained": "/blog/what-is-crypto-slippage-a-beginner-s-guide/",
  "/blog/what-is-a-crypto-public-key-the-digital-lock-explained": "/blog/what-is-a-public-key-india-guide/",
  "/blog/what-is-crypto-mempool-the-waiting-room-explained": "/blog/what-is-a-crypto-mempool-the-waiting-room-explained/",
  "/blog/what-is-a-crypto-testnet-the-sandbox-explained": "/blog/what-is-a-crypto-testnet-safe-practice-networks-explained/",
};

let manifestCache = null;

async function loadManifest(env, origin) {
  if (manifestCache) return manifestCache;
  try {
    const res = await env.ASSETS.fetch(new URL("/routes-manifest.json", origin));
    if (!res.ok) return null;
    const data = await res.json();
    manifestCache = {
      files: new Set(data.files || []),
      routes: new Set(data.routes || []),
      spaRoutes: new Set(data.spaRoutes || []),
    };
    return manifestCache;
  } catch (e) {
    return null; // fail open
  }
}

function withHeaders(response, pathname) {
  const headers = new Headers(response.headers);
  for (const [k, v] of Object.entries(SECURITY_HEADERS)) {
    if (!headers.has(k)) headers.set(k, v);
  }
  if (pathname.startsWith("/static/")) {
    headers.set("Cache-Control", "public, max-age=31536000, immutable");
  }
  return new Response(response.body, {
    status: response.status,
    statusText: response.statusText,
    headers,
  });
}

export default {
  async fetch(request, env) {
    const url = new URL(request.url);

    if (url.hostname === "www.cryptobeginner.in") {
      url.hostname = "cryptobeginner.in";
      return Response.redirect(url.toString(), 301);
    }

    if (url.pathname === "/feed.xml" || url.pathname.startsWith("/api/")) {
      const target = BACKEND + url.pathname + url.search;
      return fetch(target, request);
    }

    if (url.pathname === "/sitemap.xml") {
      // Backend sitemap is built from the DB and still lists the 28
      // redirecting duplicate-variant URLs above; strip them so the
      // sitemap only contains canonical 200 URLs. Fail open to original.
      try {
        const res = await fetch(BACKEND + "/sitemap.xml", request);
        if (!res.ok) return res;
        let xml = await res.text();
        for (const path of Object.keys(REDIRECTS)) {
          const loc = `https://cryptobeginner.in${path}`;
          xml = xml.replace(
            new RegExp(`<url>\\s*<loc>${loc.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")}/?</loc>[\\s\\S]*?</url>\\s*`, "g"),
            ""
          );
        }
        const headers = new Headers(res.headers);
        headers.delete("content-length");
        return new Response(xml, { status: res.status, headers });
      } catch (e) {
        return fetch(BACKEND + "/sitemap.xml", request);
      }
    }

    const redirectPath = url.pathname.length > 1 ? url.pathname.replace(/\/+$/, "") : url.pathname;
    if (REDIRECTS[redirectPath]) {
      return Response.redirect(url.origin + REDIRECTS[redirectPath], 301);
    }

    const manifest = await loadManifest(env, url.origin);
    if (manifest) {
      const path = url.pathname;
      const normalized = path.length > 1 ? path.replace(/\/+$/, "") : path;
      if (manifest.spaRoutes.has(normalized)) {
        const res = await env.ASSETS.fetch(new URL("/index.html", url.origin));
        return withHeaders(res, path);
      }
      const known =
        manifest.files.has(path) ||
        manifest.routes.has(normalized) ||
        manifest.routes.has(path);
      if (!known) {
        const res = await env.ASSETS.fetch(new URL("/404.html", url.origin));
        const headers = new Headers(res.headers);
        for (const [k, v] of Object.entries(SECURITY_HEADERS)) {
          if (!headers.has(k)) headers.set(k, v);
        }
        return new Response(res.body, { status: 404, headers });
      }
    }

    const res = await env.ASSETS.fetch(request);
    return withHeaders(res, url.pathname);
  },
};
