# Period structure of bark beetle disturbance along a temperature gradient: an empirical bifurcation diagram for British Columbia forests

## Abstract

Simple population models climb from cycles to chaos along a control parameter, and temperature is the natural control parameter for an ectotherm. We built an empirical bifurcation diagram for mountain pine beetle (Dendroctonus ponderosae) in British Columbia: annual damage extent and newly affected area for each of eight natural resource regions, 1961 to 2025, from 1.17 million aerial survey polygons, arrayed against regional mean annual temperature spanning 7.8 degrees Celsius. Under decision rules fixed before any outcome was computed, and a synthetic-truth pipeline test passed beforehand, the diagram is flat: every region shares a dominant period of 24 years, significant against red-noise surrogates in four regions and classified intermittent, bursts over long quiescence, in the other four. The ordered-regime hypothesis is disconfirmed in the strongest way available to it, zero variance in the outcome, and no period-doubling signature or Feigenbaum spacing is estimable. What the record shows instead is one provincially synchronous outbreak wave riding across the whole thermal gradient, with intermittency, not period doubling, as the only regime alternative in evidence.

## Figure 1

Study area. The eight natural resource regions of British Columbia, Canada, over annual mean temperature from the CHELSA 1981 to 2010 climatology at 30 arc-seconds, cropped to the province, projected to 1 km and masked to the regions. The temperature surface is the study’s control axis and the regions are the analysis units. Region boundaries are the BC openmaps administrative layer, simplified at 500 m. Projection NAD83 / BC Albers (EPSG 3005).

![Study area. The eight natural resource regions of British Columbia, Canada, over annual mean temperature from the CHELSA 1981 to 2010 climatology at 30 arc-seconds, cropped to the province, projected to 1 km and masked to the regions. The temperature surface is the study’s control axis and the regions are the analysis units. Region boundaries are the BC openmaps administrative layer, simplified at 500 m. Projection NAD83 / BC Albers (EPSG 3005).](03.outputs/figures/fig-studyarea-1.png)


## Table 1

Analysis regions. The eight natural resource regions of British Columbia with their areas and their mean annual temperature from the CHELSA climatology, the study’s control axis. Areas are computed from the simplified boundary geometry and rounded to the nearest hundred square kilometres.

| Region | Area (km2) | Mean annual temperature (C) |
|---|---|---|
| Northeast | 175,400 | -0.73 |
| Omineca | 158,200 | 0.01 |
| Skeena | 263,300 | 0.17 |
| Kootenay-Boundary | 82,300 | 1.65 |
| Cariboo | 82,500 | 2.48 |
| Thompson-Okanagan | 75,100 | 3.07 |
| South Coast | 46,200 | 4.7 |
| West Coast | 156,700 | 7.04 |


## Table 2

Datasets, their role in the analysis, and their access terms. Licence wording, where read, was read from the source on 2026-08-16 and is recorded verbatim in the input manifest; the CHELSA licence page could not be read on that date and is recorded as unread.

| Dataset | Role | Source | Licence |
|---|---|---|---|
| Pest Infestation Polygons, multi-year archive | Outcome: annual damage extent and newly affected area per region | BC Data Catalogue | Open Government Licence - British Columbia |
| Natural resource region boundaries | Analysis regions and cartography | BC openmaps WFS (ADM_NR_REGIONS_SPG) | Open Government Licence - British Columbia |
| CHELSA bio1 climatology, 1981 to 2010 | Control axis: regional mean annual temperature | chelsa-climate.org, envicloud object store | Not yet read; recorded as unread in the manifest |


## Table 3

Pipeline test on synthetic series with known truth, fifty replicates per class at the real series length. Correct rate is the share of replicates assigned to the planted class; the final row is the false-positive rate of the H1 gradient test on five hundred simulated noise gradients against its nominal 0.05.

| Truth | Assigned (modal) | Correct rate |
|---|---|---|
| white noise | aperiodic | 0.98 |
| AR(1) red noise | aperiodic | 0.94 |
| periodic | periodic | 1 |
| period-doubled | period-doubled | 0.72 |
| chaotic logistic | aperiodic | 0.66 |
| intermittent | intermittent | 0.5 |
| H1 on noise gradients | - | 0 |


## Table 4

Regional spread series of the selected agent over the analysis window: years of record, nonzero years, and the coefficient of variation of damage extent and newly affected area.

| Region | Years | Nonzero years | Extent CV | New-area CV |
|---|---|---|---|---|
| Northeast | 65 | 24 | 2.77 | 2.81 |
| Omineca | 65 | 47 | 2.18 | 2.17 |
| Skeena | 65 | 52 | 2.24 | 2.19 |
| Kootenay-Boundary | 65 | 58 | 1.73 | 1.74 |
| Cariboo | 65 | 59 | 2.68 | 2.95 |
| Thompson-Okanagan | 65 | 63 | 2.55 | 2.41 |
| South Coast | 65 | 52 | 2.21 | 2.21 |
| West Coast | 65 | 40 | 2.55 | 2.66 |


## Table 5

Dynamical regime per regional series: dominant spectral period with its surrogate p-value, secondary period where one is significant, burstiness and quiescence of the newly affected area series, and the assigned class under the pre-stated rules. A p of 0 means no surrogate of the 1,000 exceeded the observed maximum, that is p below 0.001.

| Region | Temperature (C) | Dominant period | p (peak) | Secondary period | Burstiness | Quiescence | Regime class |
|---|---|---|---|---|---|---|---|
| Northeast | -0.73 | 24 | 0 | NA | 0.48 | 0.88 | periodic |
| Omineca | 0.01 | 24 | 0.035 | NA | 0.37 | 0.78 | periodic |
| Skeena | 0.17 | 24 | 0.1 | NA | 0.37 | 0.8 | intermittent |
| Kootenay-Boundary | 1.65 | 24 | 0.622 | NA | 0.27 | 0.77 | intermittent |
| Cariboo | 2.48 | 24 | 0.004 | NA | 0.49 | 0.85 | periodic |
| Thompson-Okanagan | 3.07 | 24 | 0.398 | NA | 0.41 | 0.89 | intermittent |
| South Coast | 4.7 | 24 | 0.089 | NA | 0.38 | 0.86 | intermittent |
| West Coast | 7.04 | 24 | 0 | NA | 0.45 | 0.86 | periodic |


## Figure 2

The empirical bifurcation diagram. Dominant spectral period of each region’s damage extent series against the region’s mean annual temperature. Filled symbols mark periods significant against 1,000 AR(1) surrogates at the 95th percentile; hollow symbols are the band maximum without significance. Symbol shape marks the assigned regime class. The vertical axis is log base 2, so a period-doubling cascade would climb it in equal steps.

![The empirical bifurcation diagram. Dominant spectral period of each region’s damage extent series against the region’s mean annual temperature. Filled symbols mark periods significant against 1,000 AR(1) surrogates at the 95th percentile; hollow symbols are the band maximum without significance. Symbol shape marks the assigned regime class. The vertical axis is log base 2, so a period-doubling cascade would climb it in equal steps.](03.outputs/figures/fig-bifurcation-1.png)


## Table 6

Hypothesis tests under the pre-stated rules. H1 is the one-sided Spearman permutation test of dominant period against temperature in the declared negative direction; H2 the count comparison of period-doubled against intermittent regions with an exact binomial p; H3 the conditional Feigenbaum-interval comparison, which runs only if three or more successive doubling thresholds are locatable. H1 and H2 are Holm-corrected as the confirmatory family.

| Hypothesis | Estimate | p | p (Holm) | Verdict |
|---|---|---|---|---|
| H1 ordered regime change with temperature | rho undefined: dominant period 24 years in every region | - | - | disconfirmed |
| H2 period-doubling against intermittency | 0 doubled vs 4 intermittent | 0.1250 | 0.1250 | intermittency |
| H3 Feigenbaum interval ratio (conditional) | 0 doubling thresholds located | - | - | no Feigenbaum ratio is estimated |


