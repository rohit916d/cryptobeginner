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

    if (url.pathname === "/sitemap.xml" || url.pathname.startsWith("/api/")) {
      const target = BACKEND + url.pathname + url.search;
      return fetch(target, request);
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
