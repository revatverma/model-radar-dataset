# Model Radar — Open AI Model Dataset

Live dataset of AI models: pricing per million tokens, context windows, input modalities, reasoning and open-weight flags, benchmarks and serving platforms.

- **Live dashboard:** https://radar.revai.dev/
- **Dataset page:** https://radar.revai.dev/dataset.html
- **Catalogue:** https://radar.revai.dev/catalogue.html
- **Changes feed (RSS):** https://radar.revai.dev/feed.xml
- **Last refreshed:** 2026-12-21 (340 models, 57 labs, 330 platforms)

## Files

| File | Description |
|---|---|
| `data/models.csv` | One row per model (18 columns, see schema below). Best for spreadsheets, SQL, pandas. |
| `data/snapshot.json` | Full JSON snapshot: `models[]`, `labs[]`, `platforms[]`, `meta` (sources, counts, change feed). |
| `data/feed.xml` | RSS 2.0 feed of recent model additions, price moves and capability changes. |

## `data/models.csv` schema

| Column | Type | Notes |
|---|---|---|
| `id` | string | Canonical model id (e.g. `vendor/model`) |
| `name` | string | Display name |
| `lab` | string | Model maker / lab |
| `context_window` | integer | Max input context in tokens |
| `max_output` | integer | Max output tokens |
| `input_price_per_1m` | number | USD per 1M input tokens (blank if not published) |
| `output_price_per_1m` | number | USD per 1M output tokens (blank if not published) |
| `free` | boolean | `true` when listed at $0 input and $0 output |
| `image_in`, `pdf_in`, `audio_in`, `video_in` | boolean | Input modality support |
| `reasoning` | boolean | Reasoning model support |
| `tools` | boolean | Tool / function calling support |
| `open_weights` | boolean | Open weights available |
| `knowledge_cutoff` | string | Knowledge cutoff if published |
| `release_date` | date | Release date if published |
| `openrouter_url` | string | Upstream model page |

## `data/snapshot.json` shape

- `meta` — `fetchedAt`, `versionId`, `sources` (OpenRouter, models.dev), `counts`, `changes[]` (recent change events)
- `models[]` — `id`, `name`, `company`, `companyName`, `description`, `context`, `maxOutput`, `pricing{input,output,cacheRead,free,...}`, `inputs`, `outputs`, `caps{textIn,imageIn,pdfIn,audioIn,videoIn,reasoning,tools,structured,webSearch,caching,openWeights}`, `reasoning`, `variants[]`, `benchmarks`, `platforms`, `openrouterUrl`, `releaseDate`, `knowledgeCutoff`
- `labs[]` — lab key, name, colour, model count
- `platforms[]` — access platforms/routers (id, name, category, api, doc, listed models)

## Refresh

The files mirror the live site's data endpoints (rebuilt every 30 minutes):

```bash
curl -fsSL https://radar.revai.dev/data/models.csv    -o data/models.csv
curl -fsSL https://radar.revai.dev/data/snapshot.json -o data/snapshot.json
curl -fsSL https://radar.revai.dev/feed.xml           -o data/feed.xml
```

Or run `bash scripts/refresh.sh`.

## Sources & attribution

Aggregated from public catalogues: [OpenRouter Models API](https://openrouter.ai/api/v1/models), [models.dev](https://models.dev), and benchmark indices from [Artificial Analysis](https://artificialanalysis.ai) and [Design Arena](https://www.designarena.ai) as republished in the OpenRouter catalogue.

If you use this data, please attribute **Model Radar** (https://radar.revai.dev/) and the upstream sources above.

## Licence

Data compilation is released under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Upstream model data remains subject to each source's terms. Prices are indicative and change frequently; verify with the provider before billing decisions. No warranty.
