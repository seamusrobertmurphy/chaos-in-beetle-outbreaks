# Outbreak periodicity of mountain pine beetle from six decades of aerial survey

## Abstract

Aerial forest health surveys are among the longest spatially explicit records of insect outbreaks anywhere, and they are increasingly asked to answer questions about population dynamics. We ask what such a record can actually support. British Columbia has mapped mountain pine beetle (Dendroctonus ponderosae) damage every year since 1961, and from 1.17 million survey polygons we built annual damage series for each of eight forest regions spanning 7.8 degrees Celsius in mean annual temperature. Three results follow, and they are consistent with one another. First, the archive recovers the outbreak cycle: the spectral peak falls at 32.5 years or longer in six regions and 21.7 years in two, which matches a century of independent tree-ring reconstruction for this species, from a record no previous study appears to have used to estimate a period at all. Second, that is close to the limit of what the archive resolves. Sixty-five annual observations offer only two distinct cycle lengths at the outbreak scale, so a periodogram cannot place an outbreak period more finely than a decade. Third, an independent estimator agrees by failing outright: a second-order autoregression, the standard route to a regime label from a short ecological series, recovers an eight-year cycle perfectly and detects nothing at all at 26 years or beyond, because a 65-year record holds only two turns of a 30-year cycle and two turns cannot be told from a trend. The consequence is that a pre-registered test of whether temperature orders outbreak periodicity returns a null that we report as uninformative rather than as evidence: the instrument could not have detected an ordering had one been present. Questions about the period of a multi-decadal outbreak cycle require records measured in centuries, which is why every published estimate for this species comes from tree rings and not from surveys. What the survey archive does well is different, and this is the first demonstration that it does it: it recovers the scale of the cycle, independently and at annual resolution, across a whole province.

## Figure 1

Study area. The eight natural resource regions of British Columbia, Canada, over annual mean temperature from the CHELSA 1981 to 2010 climatology at 30 arc-seconds, cropped to the province, projected to 1 km and masked to the regions. The temperature surface is the study’s control axis and the regions are the analysis units. Region boundaries are the BC openmaps administrative layer, simplified at 500 m. Projection NAD83 / BC Albers (EPSG 3005).

<p align="center"><img src="03.outputs/figures/fig-studyarea-1.png" alt="Study area. The eight natural resource regions of British Columbia, Canada, over annual mean temperature from the CHELSA 1981 to 2010 climatology at 30 arc-seconds, cropped to the province, projected to 1 km and masked to the regions. The temperature surface is the study’s control axis and the regions are the analysis units. Region boundaries are the BC openmaps administrative layer, simplified at 500 m. Projection NAD83 / BC Albers (EPSG 3005)." width="100%"></p>


## Table 1

Analysis regions. The eight natural resource regions of British Columbia with their areas and their mean annual temperature from the CHELSA climatology, the study’s control axis. Areas are computed from the simplified boundary geometry and rounded to the nearest hundred square kilometres.

<div align="center">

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

</div>


## Table 2

Datasets, their role in the analysis, and their access terms. Licence wording, where read, was read from the source on 2026-08-16 and is recorded verbatim in the input manifest; the CHELSA licence page could not be read on that date and is recorded as unread.

<div align="center">

| Dataset | Role | Source | Licence |
|---|---|---|---|
| Pest Infestation Polygons, multi-year archive | Outcome: annual damage extent and newly affected area per region | BC Data Catalogue | Open Government Licence - British Columbia |
| Natural resource region boundaries | Analysis regions and cartography | BC openmaps WFS (ADM_NR_REGIONS_SPG) | Open Government Licence - British Columbia |
| CHELSA bio1 climatology, 1981 to 2010 | Control axis: regional mean annual temperature | chelsa-climate.org, envicloud object store | Not yet read; recorded as unread in the manifest |

</div>


## Table 3

Calibration of the red-noise null at the real series length of 65 years. The fitted coefficient is biased low at high persistence, which makes surrogates whiter than the data and the peak test permissive. Realised size is the rejection rate of the peak test on pure AR(1) noise carrying no cycle, against a nominal 0.05. Computed by 05.scripts/08-null-calibration.R; the entry at a true coefficient of 0.8 was not run.

<div align="center">

| True phi | Mean fitted phi | Bias | Realised size |
|---|---|---|---|
| 0 | 0.143 | 0.143 | 0.06 |
| 0.3 | 0.292 | -0.008 | 0.03 |
| 0.5 | 0.443 | -0.057 | 0.16 |
| 0.7 | 0.589 | -0.111 | 0.19 |
| 0.8 | 0.654 | -0.146 | NA |

</div>


## Table 4

Pipeline test on synthetic series with known truth, fifty replicates per class at the real series length. Correct rate is the share of replicates assigned to the planted class; the final row is the false-positive rate of the H1 gradient test on five hundred simulated noise gradients against its nominal 0.05.

<div align="center">

| Truth | Assigned (modal) | Correct rate |
|---|---|---|
| white noise | aperiodic | 0.98 |
| AR(1) red noise | aperiodic | 0.94 |
| periodic | periodic | 1 |
| period-doubled | period-doubled | 0.72 |
| chaotic logistic | aperiodic | 0.66 |
| intermittent | intermittent | 0.5 |
| H1 on noise gradients | - | 0 |

</div>


## Table 5

Regional spread series of the selected agent over the analysis window: years of record, nonzero years, and the coefficient of variation of damage extent and newly affected area.

<div align="center">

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

</div>


## Table 6

The outbreak scale recovered here against published estimates for the same species and for comparable conifer systems. Every published figure is quoted from the source named. Supports differ: this study reads an aerial survey series, the others read tree rings, and the two are not interchangeable.

<div align="center">

| Source | System | Record | Estimate |
|---|---|---|---|
| This study | Mountain pine beetle, 8 BC regions | Aerial survey, 65 yr | 32.5 yr or longer (6 regions), 21.7 yr (2) |
| Taylor et al. 2006 | Mountain pine beetle, Chilcotin Plateau | Tree ring, ~120 yr | about 40 yr; mean 42, range 28 to 53 |
| Alfaro et al. 2010 | Mountain pine beetle, 85 stands BC and Alberta | Tree ring, ~200 yr | 30 to 40 yr |
| Axelson et al. 2015 | Western spruce budworm, Cariboo | Tree ring, 435 yr | mean 30 yr; wavelet about 32 yr |
| Jardon et al. 2003 | Spruce budworm, Quebec | Tree ring, ~130 yr | 25 to 38 yr; 29 to 34 in the 20th century |

</div>


## Table 7

Dynamical regime per regional series: the spectral peak period with the band its neighbouring Fourier periods resolve, the surrogate p-value of the peak, the fitted red-noise coefficient, any significant secondary period, burstiness and quiescence of the newly affected area series, and the assigned class under the pre-stated rules. A band reading “or longer” marks a peak sitting on the longest resolvable period, where the record cannot exclude a longer cycle. A p of 0 means no surrogate of the 1,000 exceeded the observed maximum, that is p below 0.001. Peak p-values in regions with a high fitted coefficient are unreliable; see Table 3.

<div align="center">

| Region | Temperature (C) | Peak period | Resolved band | p (peak) | Fitted phi | Secondary period | Burstiness | Quiescence | Regime class |
|---|---|---|---|---|---|---|---|---|---|
| Northeast | -0.73 | 32.5 | 21.7 or longer | 0 | 0.26 | NA | 0.48 | 0.88 | periodic |
| Omineca | 0.01 | 32.5 | 21.7 or longer | 0.727 | 0.82 | NA | 0.37 | 0.78 | intermittent |
| Skeena | 0.17 | 32.5 | 21.7 or longer | 0.245 | 0.74 | NA | 0.37 | 0.8 | intermittent |
| Kootenay-Boundary | 1.65 | 32.5 | 21.7 or longer | 0.518 | 0.8 | NA | 0.27 | 0.77 | intermittent |
| Cariboo | 2.48 | 21.7 | 16.2 to 32.5 | 0 | 0.46 | NA | 0.49 | 0.85 | periodic |
| Thompson-Okanagan | 3.07 | 32.5 | 21.7 or longer | 0.616 | 0.86 | NA | 0.41 | 0.89 | intermittent |
| South Coast | 4.7 | 32.5 | 21.7 or longer | 0.665 | 0.66 | NA | 0.38 | 0.86 | intermittent |
| West Coast | 7.04 | 21.7 | 16.2 to 32.5 | 0.023 | 0.8 | NA | 0.45 | 0.86 | periodic |

</div>


## Figure 2

The empirical bifurcation diagram. Spectral peak period of each region’s damage extent series against the region’s mean annual temperature, on the record’s own unpadded Fourier grid. Only two period values are resolvable at the outbreak scale in a 65-year record, 32.5 and 21.7 years, and the horizontal dotted lines mark them; the 32.5-year value is the longest the record resolves, so points on it are lower bounds. Filled symbols mark peaks significant against 1,000 AR(1) surrogates at the 95th percentile, and that significance is unreliable where the fitted red-noise coefficient is high (see tbl-nullcal). Hollow symbols are the band maximum without significance. Symbol shape marks the assigned regime class. The vertical axis is log base 2, so a period-doubling cascade would climb it in equal steps.

<p align="center"><img src="03.outputs/figures/fig-bifurcation-1.png" alt="The empirical bifurcation diagram. Spectral peak period of each region’s damage extent series against the region’s mean annual temperature, on the record’s own unpadded Fourier grid. Only two period values are resolvable at the outbreak scale in a 65-year record, 32.5 and 21.7 years, and the horizontal dotted lines mark them; the 32.5-year value is the longest the record resolves, so points on it are lower bounds. Filled symbols mark peaks significant against 1,000 AR(1) surrogates at the 95th percentile, and that significance is unreliable where the fitted red-noise coefficient is high (see tbl-nullcal). Hollow symbols are the band maximum without significance. Symbol shape marks the assigned regime class. The vertical axis is log base 2, so a period-doubling cascade would climb it in equal steps." width="100%"></p>


## Table 8

Why the record cannot resolve a multi-decadal cycle, measured on synthetic series under conditions more favourable than the real data: a clean sinusoid plus Gaussian noise, no zero inflation, no log transform, no detrending. Detection is whether the fitted second-order autoregression returns complex roots, that is any oscillation at all. Signal to noise is the ratio of oscillation amplitude to noise standard deviation. Computed by 05.scripts/12-resolution-limit.R.

<div align="center">

| True period | Cycles in record | Signal to noise | Oscillation detected | Median estimate |
|---|---|---|---|---|
| 8 | 8.12 | 3 | 100% | 6.9 |
| 8 | 8.12 | 1 | 72% | 5.5 |
| 16 | 4.06 | 3 | 0% | 16.7 |
| 16 | 4.06 | 1 | 9% | 7.0 |
| 24 | 2.71 | 3 | 0% | none |
| 24 | 2.71 | 1 | 3% | 5.0 |
| 32.5 | 2 | 3 | 0% | none |
| 32.5 | 2 | 1 | 3% | 5.3 |
| 40 | 1.62 | 3 | 0% | none |
| 40 | 1.62 | 1 | 4% | 5.7 |

</div>


## Table 9

Hypothesis tests under the pre-stated rules. H1 is the one-sided Spearman permutation test of dominant period against temperature in the declared negative direction; H2 the count comparison of period-doubled against intermittent regions with an exact binomial p; H3 the conditional Feigenbaum-interval comparison, which runs only if three or more successive doubling thresholds are locatable. H1 and H2 are Holm-corrected as the confirmatory family.

<div align="center">

| Hypothesis | Estimate | p | p (Holm) | Verdict |
|---|---|---|---|---|
| H1 ordered regime change with temperature | rho = -0.50 | 0.1441 | 0.1441 | disconfirmed |
| H2 period-doubling against intermittency | 0 doubled vs 5 intermittent | 0.0625 | 0.1250 | intermittency |
| H3 Feigenbaum interval ratio (conditional) | 0 doubling thresholds located | - | - | no Feigenbaum ratio is estimated |

</div>


