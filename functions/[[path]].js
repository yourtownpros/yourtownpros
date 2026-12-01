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
//   3. A 2-segment path under a vertical whose second segment is a
//      state slug (a state page, /<trade>/<state>/) also asks the
//      render core first, with the same ASSETS fallback.
//   4. Any other exactly-2-segment path under a vertical (a listing
//      page) first asks ASSETS. An existing static file is returned
//      byte-identical and D1 is never touched. Only on an ASSETS 404
//      is the render core called. A renderer 404 and any renderer
//      error both return the ASSETS 404 outcome.
//   5. Every other path shape delegates to ASSETS. (_routes.json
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
  "architects",
  "interior-designers",
  "hotels",
  "home-builders",
  "auto-glass",
  "auto-repair",
  "bakeries-and-cafes",
  "barbers",
  "bars",
  "bookstores",
  "car-detailing",
  "chiropractors",
  "cleaners",
  "concrete-contractors",
  "dance-studios",
  "dentists",
  "electricians",
  "fitness",
  "flooring",
  "florists",
  "hair-salons",
  "handyman",
  "hvac",
  "jewelry",
  "kitchen-remodelers",
  "lawn-and-landscaping",
  "limo-and-transportation",
  "locksmiths",
  "martial-arts",
  "massage",
  "med-spas",
  "movers",
  "nails",
  "natural-skincare",
  "optometrists",
  "painting",
  "paving-and-asphalt",
  "pawn-shops",
  "pest-control",
  "pet-boarding",
  "pet-grooming",
  "photographers",
  "plumbers",
  "restaurants",
  "roofing",
  "spas",
  "tanning",
  "tattoo",
  "towing",
  "tree-service",
  "veterinary",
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

  const isCategoryShape =
    isGet && segments.length === 3 && VERTICALS.has(segments[0]);
  const isStateShape =
    isGet &&
    segments.length === 2 &&
    VERTICALS.has(segments[0]) &&
    STATE_SLUGS.has(segments[1]);

  if (isCategoryShape || isStateShape) {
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
