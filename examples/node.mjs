// NYC New Business Licenses - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// New home improvement contractors in Brooklyn and Queens
const run = await client.actor('Turboextract/nyc-new-business-licenses').call({
    "licensedWithinDays": 60,
    "categories": [
        "home improvement"
    ],
    "boroughs": [
        "Brooklyn",
        "Queens"
    ],
    "maxResults": 200
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.businessName, item.category, item.borough);
}
