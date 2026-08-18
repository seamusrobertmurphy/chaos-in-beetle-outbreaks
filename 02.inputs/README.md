# Input data manifest

Every dataset entering `02.inputs/` is recorded here on the day it is downloaded, with
integrity hashes appended to `SHA256SUMS.txt`. Raw data are gitignored; this manifest and
the retrieval code are the reproducible record.

The licence column carries what was read from the source on the date given, quoted where
the wording matters. A dataset whose licence page has not been opened is recorded as
unread, never as public domain by assumption. Service metadata counts as the source: a
licence sitting in a service's own metadata is binding even when the endpoint is open.

No outcome analysis is run on any file here until the pre-registration is frozen.

## Downloaded

| Folder | Dataset | Source | Licence | Notes |
|---|---|---|---|---|
| `derived/` | WorldClim 2.1 bio1, annual mean temperature, 1970-2000 climatology, 2.5 arc-minutes | `geodata.ucdavis.edu/climate/worldclim/2_1/base/wc2.1_2.5m_bio.zip`, downloaded 2026-08-18 | Read from `worldclim.org/about.html` 2026-08-18, verbatim: "The data are freely available for academic use and other non-commercial use... Using the data to create maps for publishing of academic research articles is allowed." | **The control axis in use since 2026-08-18.** 658,405,521 bytes; the archive holds all 19 bioclimatic variables and only `wc2.1_2.5m_bio_1.tif` is extracted. Cropped to BC, projected to 1 km BC Albers, masked to the regions, written to `derived/bc-temperature.tif`. Data citation Fick and Hijmans 2017. Archive and extracted tif gitignored. |
| none (remote read) | CHELSA V2.1 bio1 climatology, 1981-2010, 30 arc-second | `os.zhdk.cloud.switch.ch/chelsav2/GLOBAL/climatologies/1981-2010/bio/CHELSA_bio1_1981-2010_V.2.1.tif`, read as COG over HTTP 2026-08-16 | **Never read.** The chelsa-climate.org licence page is script-rendered and could not be read on 2026-08-16 or since; no licence file sits in the bucket. Recorded as unread, never assumed. | **Superseded 2026-08-18** by WorldClim, because an unread licence cannot support submission. Retained as `derived/bc-temperature-chelsa.tif` for the comparison reported in the Methods: regional means shift by -0.98 to +0.27 C, the gradient narrows from 7.76 to 6.68 C, and the rank order of the eight regions is unchanged. Data citation Karger et al. 2017. |
| `survey/` | Pest Infestation Polygons, multi-year archive | BC Data Catalogue record `450b67bb-02d5-4526-8bc0-ac7924125a1e`, file `pest_infestation_poly.zip`; this copy taken 2026-08-16 from `budworm-beetle-attribution-test`, which retrieved it from the catalogue the same day | Open Government Licence - British Columbia, `license_title` read from the catalogue API 2026-08-16 in the sibling's manifest | 769,472,357 bytes; SHA-256 `ee982aa8...57f871` matches the sibling's recorded hash exactly. File Geodatabase in a zip, layer `pest_infestation_poly`, 1,172,716 polygons, EPSG:3005, fields incl. species code, severity code, capture year, hectares. A HEAD request on the source URL returns 404 while GET returns the file. Unpacked by `05.scripts/pipe-scan.R`. |

## Derived

Intermediate products, each regenerable from the raw inputs and gitignored unless it is a
small table the manuscript cites.

| File | Built by | Contents |
|---|---|---|
| `bc-nr-regions.geojson` | Copied 2026-08-16 from `budworm-beetle-attribution-test` (formerly `pine-fir-beetle-attribution-test`), where its `sel-12-selection-map.R` fetched it | BC natural resource regions, 8 features, EPSG 3005, simplified at 500 m. Original source: BC openmaps WFS layer `WHSE_ADMIN_BOUNDARIES.ADM_NR_REGIONS_SPG`, Open Government Licence - British Columbia. Hash in `SHA256SUMS.txt`. |
| `bc-temperature.tif` | `pipe-studyarea` chunk via `05.scripts/pipe-studyarea.R` | CHELSA bio1 annual mean temperature, cropped, projected to 1 km EPSG 3005, masked to the regions. Gitignored. |
| `agent-code-lookup.csv` | Copied 2026-08-16 from `budworm-beetle-attribution-test` | 44 pest species codes with common and Latin names, harvested there from the current-year web service. |
| `agent-scan.csv` | `pipe-scan` | Polygon count and mapped hectares per species code and capture year, one SQLite pass over the archive's attribute table. |
| `agent-choice.csv` | `pipe-scan` | The selected agent under the pre-stated counting rule, with the analysis window bounds. |
| `agent-polys.gpkg` | `pipe-extract` | The selected agent's polygons, all severities and years, streamed out of the File Geodatabase. Gitignored. |
| `regional-series.csv` | `pipe-series` | Damage extent and newly affected area per region and year, 500 m rasterised, three-year persistence horizon. |

## Planned

The confirmatory tier's raw input, the multi-year pest infestation polygon archive from the
BC Data Catalogue (record `450b67bb-02d5-4526-8bc0-ac7924125a1e`), is not yet downloaded.
Retrieval is already scripted in `budworm-beetle-attribution-test` and enters here after
the pre-registration locks the design; its licence (OGL-BC) was read from the catalogue API
2026-08-16 in that repository's manifest.

## Streaming or on-demand

Sources used without a local copy: web services, cloud archives, and anything whose licence
forbids bulk download. Record the endpoint, the terms read from the live page, and the date.

- None yet.
