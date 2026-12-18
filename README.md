<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="InfoCasas Scraper API by Piloterr – scrape InfoCasas data as JSON" width="100%"></a>
</p>

# InfoCasas Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr InfoCasas Scraper API** lets you extract public data from InfoCasas as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **InfoCasas Property API** — Read one InfoCasas home for sale, including its price, place, description, images, and agency.
- **InfoCasas Search API** — List InfoCasas homes for sale for a keyword or a listing URL, with price, place, and agency.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [InfoCasas Property API](#infocasas-property-api) | `/v2/infocasas/property` | 100 | Read one InfoCasas home for sale, including its price, place, description, images, and agency. |
| [InfoCasas Search API](#infocasas-search-api) | `/v2/infocasas/search` | 100 | List InfoCasas homes for sale for a keyword or a listing URL, with price, place, and agency. |

## Table of contents

- [How it works](#how-it-works)
- [InfoCasas Property API](#infocasas-property-api)
- [InfoCasas Search API](#infocasas-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## InfoCasas Property API

Read one InfoCasas home for sale, including its price, place, description, images, and agency.

`GET | POST https://api.piloterr.com/v2/infocasas/property` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Property URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/infocasas/property",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.infocasas.com.uy/casa-de-4-dormitorios-y-garaje-en-parque-rodo-y-punta-carretas-gran-potencial-constructivo/194547192",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type InfocasasProperty = {
  id?: string;
  url?: string;
  image?: string;
  price?: number;
  rooms?: number;
  title?: string;
  images?: string[];
  address?: string;
  area_m2?: number;
  land_m2?: number;
  bedrooms?: number;
  latitude?: number;
  location?: string;
  bathrooms?: number;
  longitude?: number;
  operation?: string;
  posted_at?: string;
  reference?: string;
  attributes?: {
    name?: string;
    value?: string;
  }[];
  description?: string;
  seller_name?: string;
  seller_type?: string;
  price_display?: string;
  property_type?: string;
};

const params = new URLSearchParams({
  "query": "https://www.infocasas.com.uy/casa-de-4-dormitorios-y-garaje-en-parque-rodo-y-punta-carretas-gran-potencial-constructivo/194547192",
});

const response = await fetch(`https://api.piloterr.com/v2/infocasas/property?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as InfocasasProperty;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/infocasas/property
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.infocasas.com.uy/casa-de-4-dormitorios-y-garaje-en-parque-rodo-y-punta-carretas-gran-potencial-constructivo/194547192"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "194547192",
  "url": "https://www.infocasas.com.uy/casa-de-4-dormitorios-y-garaje-en-parque-rodo-y-punta-carretas-gran-potencial-constructivo/194547192",
  "image": "https://cdn2.infocasas.com.uy/repo/img/6af53ba1dc347_infocdn__tttmuqhffstf8z2jd3g3ohzb4lfthsttrzueijiqjpg.jpg",
  "price": 365000,
  "rooms": 5,
  "title": "Casa de 4 Dormitorios y Garaje en Parque Rodó / Punta Carretas - Gran Potencial Constructivo",
  "images": [
    "https://cdn2.infocasas.com.uy/repo/img/6af53ba1dc347_infocdn__tttmuqhffstf8z2jd3g3ohzb4lfthsttrzueijiqjpg.jpg",
    "https://cdn2.infocasas.com.uy/repo/img/6af53ba01bb81_infocdn__wg1rij3duydnjmbmx16liwr9rzak6ckjlsa0i54bjpg.jpg"
  ],
  "address": "Avenida Sarmiento 2292, Montevideo Departamento de Montevideo, Uruguay",
  "area_m2": 158,
  "land_m2": 78,
  "bedrooms": 4,
  "latitude": -34.9150004,
  "location": "Punta Carretas, Montevideo",
  "bathrooms": 2,
  "longitude": -56.164233,
  "operation": "Venta",
  "posted_at": "2026-11-11",
  "reference": "QY1E87B",
  "attributes": [
    {
      "name": "Tipo de Propiedad",
      "value": "Casa"
    },
    {
      "name": "Estado",
      "value": "Excelente estado"
    }
  ],
  "description": "Excelente oportunidad sobre Av. Sarmiento, en una ubicación estratégica entre Parque Rodó y Punta Carretas. A pasos de la Rambla, del Est…",
  "seller_name": "example",
  "seller_type": "inmobiliaria",
  "price_display": "U$S 365.000",
  "property_type": "Casa"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `image` | string |  |
| `price` | integer |  |
| `rooms` | integer |  |
| `title` | string |  |
| `images` | string[] |  |
| `address` | string |  |
| `area_m2` | integer |  |
| `land_m2` | integer |  |
| `bedrooms` | integer |  |
| `latitude` | number |  |
| `location` | string |  |
| `bathrooms` | integer |  |
| `longitude` | number |  |
| `operation` | string |  |
| `posted_at` | string |  |
| `reference` | string |  |
| `attributes[]` | object[] |  |
| `attributes[].name` | string |  |
| `attributes[].value` | string |  |
| `description` | string |  |
| `seller_name` | string |  |
| `seller_type` | string |  |
| `price_display` | string |  |

## InfoCasas Search API

List InfoCasas homes for sale for a keyword or a listing URL, with price, place, and agency.

`GET | POST https://api.piloterr.com/v2/infocasas/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or an InfoCasas listing URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/infocasas/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "montevideo",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type InfocasasSearch = {
  results?: {
    id?: string;
    url?: string;
    image?: string;
    price?: number;
    title?: string;
    area_m2?: number;
    bedrooms?: number;
    location?: string;
    bathrooms?: number;
    operation?: string;
    posted_at?: string;
    seller_name?: string;
    price_display?: string;
    property_type?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "montevideo",
});

const response = await fetch(`https://api.piloterr.com/v2/infocasas/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as InfocasasSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/infocasas/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "montevideo"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "194547192",
      "url": "https://www.infocasas.com.uy/casa-de-4-dormitorios-y-garaje-en-parque-rodo-y-punta-carretas-gran-potencial-constructivo/194547192",
      "image": "https://cdn2.infocasas.com.uy/repo/img/6af53ba1dc347_infocdn__tttmuqhffstf8z2jd3g3ohzb4lfthsttrzueijiqjpg.jpg",
      "price": 365000,
      "title": "Casa de 4 Dormitorios y Garaje en Parque Rodó / Punta Carretas - Gran Potencial Constructivo",
      "area_m2": 158,
      "bedrooms": 4,
      "location": "Punta Carretas, Montevideo",
      "bathrooms": 2,
      "operation": "Venta",
      "posted_at": "2026-11-11",
      "seller_name": "example",
      "price_display": "U$S 365.000",
      "property_type": "Casa"
    }
  ],
  "pagination": {
    "next": "https://www.infocasas.com.uy/venta/pagina2",
    "page": 1,
    "per_page": 21,
    "total_pages": 3640,
    "total_results": 76429
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].title` | string |  |
| `results[].area_m2` | integer |  |
| `results[].bedrooms` | integer |  |
| `results[].location` | string |  |
| `results[].bathrooms` | integer |  |
| `results[].operation` | string |  |
| `results[].posted_at` | string |  |
| `results[].seller_name` | string |  |
| `results[].price_display` | string |  |
| `results[].property_type` | string |  |
| `pagination` | object |  |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Property | Search |
|---|---|---|
| cURL (Bash) | [`property`](examples/curl/property.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`property`](examples/php/property.php) | [`search`](examples/php/search.php) |
| C# | [`property`](examples/csharp/Property.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`property`](examples/go/property.go) | [`search`](examples/go/search.go) |
| Java | [`property`](examples/java/PropertyExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`property`](examples/ruby/property.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`property`](examples/nodejs/property.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — InfoCasas plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape InfoCasas?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/infocasas/property` **100**, `/v2/infocasas/search` **100**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the InfoCasas API return?

Each endpoint returns structured JSON: **InfoCasas Property** — `id`, `url`, `image`, `price`, `rooms`, `title`; **InfoCasas Search** — `results[]`, `results[].id`, `results[].url`, `results[].image`, `results[].price`, `results[].title`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Automobile.tn Scraper API](https://github.com/piloterr/automobiletn-scraper)
- [Autoplius Scraper API](https://github.com/piloterr/autoplius-scraper)
- [AutoScout24 Scraper API](https://github.com/piloterr/autoscout24-scraper)
- [Autotalli Scraper API](https://github.com/piloterr/autotalli-scraper)
- [Autotrader Scraper API](https://github.com/piloterr/autotrader-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>InfoCasas is a trademark of its respective owner. This repository is not affiliated with or endorsed by InfoCasas. Examples are released under the MIT license.</sub>
