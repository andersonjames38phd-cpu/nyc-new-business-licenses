# NYC New Business Licenses: DCWP License Leads with Phone Numbers

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/nyc-new-business-licenses)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.002%20per%20business-brightgreen)](#pricing)

**Export new New York City business licenses from the Department of Consumer and Worker Protection (DCWP) with business name, license category, license number, status, phone, address, borough, ZIP, coordinates and license dates.** Filter by category, borough, ZIP or keyword. No API key.

NYC licensed 771 new businesses in the 30 days to 20 November, and 682 of them list a phone number. 424 were electronics stores and 131 were home improvement contractors. Brooklyn led with 246, then Queens with 192.

**Try it now →** [apify.com/Turboextract/nyc-new-business-licenses](https://apify.com/Turboextract/nyc-new-business-licenses)

---

## Why this exists

- DCWP publishes every business license in New York City in one large open data table.
- New licenses have to be picked out by creation date, and they appear about two weeks late.
- Licenses for individual people are mixed in with storefronts and contractors.
- Insurers, wholesalers and software vendors want new NYC businesses with phone numbers in one sheet.

---

## Who this is for

- **Contractor insurance and bonding agents**: every new home improvement contractor needs both
- **Wholesalers and distributors** supplying new electronics, phone and repair stores
- **Payment, POS and software vendors** selling to new storefronts
- **Accountants, payroll firms and lenders** serving new small businesses
- **Marketing agencies** offering websites and local ads to new shops

---

## What you get

```json
{
  "businessName": "Lexora Construction LLC",
  "category": "Home Improvement Contractor",
  "licenseNumber": "2139495-DCWP",
  "licenseType": "Premises",
  "licenseStatus": "Active",
  "licenseCreatedDate": "2026-11-20",
  "licenseExpirationDate": "2029-02-28",
  "phone": "(917) 803-6641",
  "street": "120 FORSYTH ST",
  "city": "NEW YORK",
  "state": "NY",
  "zipCode": "10002",
  "borough": "Manhattan",
  "latitude": 40.719234,
  "longitude": -73.99241
}
```

The sample is shortened. Every row also includes the DCWP business ID and the tax lot (BBL).

---

## How it works

```mermaid
flowchart LR
    A[Date range and filters] --> B[DCWP license data on NYC Open Data] --> C[Newest licenses first] --> D[Clean rows with phone]
```

---

## Quick start

1. Click **Try for free**.
2. Set **Licensed within days**, like 30.
3. Add **Categories**, like `home improvement`, or **Boroughs**, like `Brooklyn`.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~nyc-new-business-licenses/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"licensedWithinDays": 30, "withPhoneOnly": true, "maxResults": 500}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/nyc-new-business-licenses").call(run_input={"categories": ["home improvement"], "boroughs": ["Queens"]})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["businessName"], row["category"], row["phone"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `licensedWithinDays` | 30 | Licenses created in the last N days of published data |
| `categories` | – | Words in the license category |
| `boroughs` | – | Manhattan, Brooklyn, Queens, Bronx or Staten Island |
| `zipCodes` | – | ZIP codes or prefixes |
| `keywords` | – | Words in the business name |
| `withPhoneOnly` | false | Only businesses with a phone number |
| `includeIndividuals` | false | Also include licenses issued to individual people |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.002 per business delivered.** 1,000 businesses cost $2.

| Option | 1,000 businesses |
|---|---|
| **NYC New Business Licenses** | **$2** |
| Paid new business lead lists | $100s per month |
| Searching the DCWP license site one by one | hours every week |

---

## Common use cases

- **Insurance and bond leads** for new home improvement contractors
- **Wholesale prospecting** to new electronics and secondhand stores
- **POS and payments outreach** to new storefronts by borough
- **Territory planning** with counts by category, borough and ZIP
- **Datasets**: new business formation in New York City for research or AI

---

## Tips for best results

- NYC publishes licenses about two weeks late, so the window counts back from the newest license in the data, not from today.
- Schedule a weekly run with **Licensed within days** at 7 to get each new batch.
- Turn on **With phone only** for call lists.

---

## Pairs well with

- [New York New Liquor Licenses](https://apify.com/Turboextract/new-york-new-liquor-licenses): new bars, restaurants and stores licensed by the SLA
- [NYC Procurement Notices](https://apify.com/Turboextract/nyc-procurement-notices): city contract awards and solicitations
- [New Business Registrations](https://apify.com/Turboextract/new-business-registrations): new LLCs and corporations in five states

---

## FAQ

**Do I need a key?** No. The actor reads DCWP license data from NYC Open Data.

**How fresh is the data?** The city updates the file daily, but new licenses appear about two weeks after they are issued.

**What counts as new?** A license whose creation date falls in your window. Renewals keep the original creation date.

**Which businesses need a DCWP license?** Home improvement contractors, electronics stores, secondhand dealers, garages and parking lots, tow companies, locksmiths, debt collectors, self-storage facilities, tobacco retailers and more.

**Are individuals included?** Not by default. Turn on Include individual licenses to add pedicab drivers, sightseeing guides and other personal licenses.

---

## SEO keywords

NYC new business licenses, New York City new business list, DCWP license data, new home improvement contractors NYC, NYC business leads with phone, new stores Brooklyn, NYC license lookup export, new businesses Queens

---

## Support

- Actor page: https://apify.com/Turboextract/nyc-new-business-licenses
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
