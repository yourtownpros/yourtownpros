// YourTownPros Pages Function adapter. Renderer rollout plan 2026-11-15,
// section 1.2, extended Nov 30 2026 for D1-templated category and state
// pages. The render core lives in ./_renderer.mjs (generated, do not
// edit there).
//
// Behavior, in order:
//   1. Non-GET/HEAD requests delegate to the Pages asset store (ASSETS).
//   2. A 3-segment path under an included vertical (a category page,
//      /<trade>/<state>/<city>/) asks the render core first. A rendered
//      page is served; a renderer 404 or any renderer error falls back
//      to ASSETS, so a town the renderer cannot serve keeps its static
//      page byte-identical, and the render layer can never take a
//      static path down with it.
//   2b. A 4-segment path under an included vertical whose second
//      segment is a state slug (a subcategory page,
//      /<trade>/<state>/<city>/<subcategory>/) also asks the render
//      core first, with the same ASSETS fallback; the renderer
//      404s combos with no subcategory_pages row.
//   3. A 2-segment path under a vertical whose second segment is a
//      state slug (a state page, /<trade>/<state>/) also asks the
//      render core first, with the same ASSETS fallback.
//   4. A 1-segment path naming a vertical or a state (a trade hub or
//      a state hub), and a 2-segment path whose first segment is a
//      state slug (a town hub), also ask the render core first, with
//      the same ASSETS fallback.
//   5. Any other exactly-2-segment path under a vertical (a listing
//      page) first asks ASSETS. An existing static file is returned
//      byte-identical and D1 is never touched. Only on an ASSETS 404
//      is the render core called. A renderer 404 and any renderer
//      error both return the ASSETS 404 outcome.
//   6. Every other path shape delegates to ASSETS. (_routes.json
//      already scopes invocation to the vertical prefixes below; the
//      segment and vertical checks here are the same rules enforced
//      in code.)
//
// The vertical list is generated from the generator's TAXONOMY plus its
// HOUSE_VERTS (package of record: ytpgen s02_data_tables.py) and the
// mapping pack's 10 new verticals (vertical-mapping-pack-2026-11-14),
// identical to _routes.json. Never hand-maintain it in either file.

import renderer from "./_renderer.mjs";

const VERTICALS = new Set([
  "accounting-and-tax",
  "adult-entertainment",
  "american-restaurants",
  "animal-shelters-and-rescues",
  "appliance-repair",
  "architects",
  "asian-restaurants",
  "auto-glass",
  "auto-parts",
  "auto-repair",
  "bakeries-and-cafes",
  "banks-and-credit-unions",
  "barbers",
  "bars",
  "bbq",
  "bookstores",
  "breweries",
  "breakfast-and-brunch",
  "burgers",
  "cannabis-dispensaries",
  "car-dealers",
  "car-detailing",
  "casinos",
  "childcare-and-preschool",
  "chimney",
  "counseling-and-therapy",
  "chinese-restaurants",
  "chiropractors",
  "cleaners",
  "clothing-and-boutiques",
  "community-resources",
  "concrete-contractors",
  "contractors",
  "dance-studios",
  "delis-and-sandwich-shops",
  "dentists",
  "diners",
  "electricians",
  "fencing",
  "entertainment-venues",
  "fast-food",
  "fitness",
  "flooring",
  "florists",
  "food-trucks",
  "french-restaurants",
  "funeral-homes",
  "garage-doors",
  "gift-shops",
  "grocery-and-convenience",
  "hair-salons",
  "handyman",
  "hardware-stores",
  "home-builders",
  "hotels",
  "hvac",
  "ice-cream-and-desserts",
  "indian-restaurants",
  "insurance",
  "interior-designers",
  "italian-restaurants",
  "japanese-restaurants",
  "jewelry",
  "kitchen-remodelers",
  "korean-restaurants",
  "latin-american-restaurants",
  "lawn-and-landscaping",
  "legal-services",
  "limo-and-transportation",
  "liquor-stores",
  "locksmiths",
  "marketing-and-advertising",
  "martial-arts",
  "massage",
  "med-spas",
  "mediterranean-restaurants",
  "mexican-restaurants",
  "movers",
  "nails",
  "natural-skincare",
  "notary-public",
  "optometrists",
  "painting",
  "paving-and-asphalt",
  "pawn-shops",
  "pest-control",
  "pet-boarding",
  "pet-grooming",
  "pet-stores",
  "photographers",
  "physical-therapy",
  "pizzerias",
  "plumbers",
  "powersports-and-trailers",
  "psilocybin-healing-centers",
  "real-estate",
  "restaurants",
  "roofing",
  "scooter-and-e-bike-repair",
  "seafood-restaurants",
  "self-storage",
  "septic",
  "smoke-shops",
  "spas",
  "statues-and-landmarks",
  "steakhouses",
  "tanning",
  "tattoo",
  "thai-restaurants",
  "towing",
  "tree-service",
  "vending-and-coin-operated",
  "veterinary",
  "vietnamese-restaurants",
  "website-design",
]);

// State slugs from the D1 states table (50 states + Puerto Rico).
const STATE_SLUGS = new Set([
  "alabama", "alaska", "arizona", "arkansas", "california", "colorado",
  "connecticut", "delaware", "florida", "georgia", "hawaii", "idaho",
  "illinois", "indiana", "iowa", "kansas", "kentucky", "louisiana",
  "maine", "maryland", "massachusetts", "michigan", "minnesota",
  "mississippi", "missouri", "montana", "nebraska", "nevada",
  "new-hampshire", "new-jersey", "new-mexico", "new-york",
  "north-carolina", "north-dakota", "ohio", "oklahoma", "oregon",
  "pennsylvania", "puerto-rico", "rhode-island", "south-carolina",
  "south-dakota", "tennessee", "texas", "utah", "vermont", "virginia",
  "washington", "west-virginia", "wisconsin", "wyoming",
]);

export async function onRequest(context) {
  const { request, env } = context;
  const segments = new URL(request.url).pathname
    .split("/")
    .filter((s) => s.length > 0);
  const isGet = request.method === "GET" || request.method === "HEAD";

  // Live search API (Dec 7, 2026): /api/search is served by the render
  // core from D1. On a core fault the JSON error is returned as-is, so
  // the search page can fall back to its static chain.
  if (segments.length === 2 && segments[0] === "api" && segments[1] === "search") {
    try {
      return await renderer.fetch(request, env, context);
    } catch (err) {
      return new Response(JSON.stringify({ error: "search_unavailable" }), {
        status: 500,
        headers: { "Content-Type": "application/json; charset=utf-8" },
      });
    }
  }

  // Live typeahead API (Dec 7, 2026): /api/typeahead is served by the
  // render core from D1, replacing the Dec 1 static typeahead.json in
  // the header search. Same fail shape as /api/search: on a core fault
  // the JSON error is returned as-is and the header script falls back
  // to the static file.
  if (segments.length === 2 && segments[0] === "api" && segments[1] === "counts") {
    try {
      return await renderer.fetch(request, env, context);
    } catch (err) {
      return new Response(JSON.stringify({ error: "counts_unavailable" }), {
        status: 500,
        headers: { "Content-Type": "application/json; charset=utf-8" },
      });
    }
  }

  if (segments.length === 2 && segments[0] === "api" && segments[1] === "typeahead") {
    try {
      return await renderer.fetch(request, env, context);
    } catch (err) {
      return new Response(JSON.stringify({ error: "typeahead_unavailable" }), {
        status: 500,
        headers: { "Content-Type": "application/json; charset=utf-8" },
      });
    }
  }

  // Live sitemaps from D1 (Dec 8, 2026): /sitemap*.xml is served by the
  // render core from D1, replacing the Dec 2 static files. Same fail-open
  // shape as the category paths below: a core fault or a non-200 falls
  // through to the static file, so a fault degrades freshness, never
  // the sitemap itself.
  const isSitemapPath =
    isGet &&
    segments.length === 1 &&
    /^sitemap(-[a-z0-9]+(-[a-z0-9]+)*)?\.xml$/.test(segments[0]);
  if (isSitemapPath) {
    try {
      const sitemap = await renderer.fetch(request, env, context);
      if (sitemap.status === 200) return sitemap;
    } catch (err) {
      // Fall through to the static file.
    }
    return env.ASSETS.fetch(request);
  }

  // Footer-link redirects (Dec 7, 2026 QA): these three paths match
  // no render shape, so without this the adapter drops them to static
  // assets and they 404. Hand them to the render core, whose redirects
  // table sends them on (301); if the core does not redirect, fall
  // through to the static page as before.
  const joinedPath = segments.join("/");
  const isRedirectOnlyPath =
    isGet &&
    (joinedPath === "cleaners-laundry" ||
      joinedPath === "how-it-works" ||
      joinedPath === "business/dashboard" ||
      // Sweep fix P-1 (2026-12-09): /business/vending/ has no page of its
      // own; the redirects table sends it to the vending apply page, the
      // same target the business dashboard's Grow section links to.
      joinedPath === "business/vending");
  if (isRedirectOnlyPath) {
    try {
      const rendered = await renderer.fetch(request, env, context);
      if (rendered.status >= 300 && rendered.status < 400) {
        return rendered;
      }
    } catch (err) {
      // Fall through to the static page.
    }
    return env.ASSETS.fetch(request);
  }

  // Malformed segments (Dec 9, 2026, Senior-QA F1): every slug this
  // site serves (trade, state, city, listing, subcategory) is drawn
  // from [a-z0-9-]. A segment outside that alphabet (percent-encoded,
  // non-ASCII, uppercase) can never match a D1 row, but the shape
  // checks below still hand it to the render core, whose
  // static-origin passthrough loops on this shape and the edge
  // answers 503. Serve the static outcome directly instead, the
  // same result /%20/ already gets outside a vertical prefix.
  const hasMalformedSegment = segments.some((s) => !/^[a-z0-9-]+$/.test(s));
  if (isGet && segments.length > 0 && hasMalformedSegment) {
    return env.ASSETS.fetch(request);
  }

  const isCategoryShape =
    isGet && segments.length === 3 && VERTICALS.has(segments[0]);
  const isSubcategoryShape =
    isGet &&
    segments.length === 4 &&
    VERTICALS.has(segments[0]) &&
    STATE_SLUGS.has(segments[1]);
  const isStateShape =
    isGet &&
    segments.length === 2 &&
    VERTICALS.has(segments[0]) &&
    STATE_SLUGS.has(segments[1]);
  const isHubShape =
    isGet &&
    segments.length === 1 &&
    (VERTICALS.has(segments[0]) || STATE_SLUGS.has(segments[0]));
  const isTownShape =
    isGet && segments.length === 2 && STATE_SLUGS.has(segments[0]);

  if (isSubcategoryShape || isCategoryShape || isStateShape || isHubShape || isTownShape) {
    try {
      const rendered = await renderer.fetch(request, env, context);
      if (
        rendered.status === 200 ||
        (rendered.status >= 300 && rendered.status < 400)
      ) {
        return rendered;
      }
    } catch (err) {
      // Fall through to the static page.
    }
    return env.ASSETS.fetch(request);
  }

  const isListingShape = isGet && segments.length === 2 && VERTICALS.has(segments[0]);

  if (!isListingShape) {
    return env.ASSETS.fetch(request);
  }

  const assetResponse = await env.ASSETS.fetch(request);
  if (assetResponse.status !== 404) {
    return assetResponse;
  }

  try {
    const rendered = await renderer.fetch(request, env, context);
    if (rendered.status === 404) {
      return assetResponse;
    }
    return rendered;
  } catch (err) {
    return assetResponse;
  }
}
