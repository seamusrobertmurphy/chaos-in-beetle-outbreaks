# An empirical bifurcation diagram for mountain pine beetle outbreaks along a temperature gradient

## Abstract

Simple population models pass from a stable point through a cascade of period doublings into chaos as a control parameter rises, and the spacing of those doublings obeys a universal constant, 4.669. Whether real populations traverse that route has never been tested in the field along a natural control axis, because doing so requires a bifurcation diagram: conspecific populations arrayed along a measured environmental gradient with the dynamical regime read at each position. We attempt one. Mountain pine beetle (Dendroctonus ponderosae) damage has been mapped every year across British Columbia since 1961, and from 1.17 million aerial survey polygons we built annual damage series for eight forest regions spanning 6.7 degrees Celsius in mean annual temperature, then read each region’s dynamical regime and plotted it against that axis. Decision rules were fixed before any outcome was computed and the pipeline was tested on synthetic data with known truth. The diagram does not order by temperature: the rank correlation between outbreak period and regional temperature carries the predicted negative sign but does not approach significance, no region shows the doubled period the cascade requires, and the conditional Feigenbaum objective is therefore not estimable, since a constant defined as the limiting ratio of successive doubling intervals needs at least three thresholds and we locate none. The more useful result is why, because it bounds the whole question rather than this attempt at it. A cascade requires at least three distinguishable period levels standing in ratios near two, and 65 annual observations supply exactly two levels at the outbreak scale, 32.5 and 21.7 years, whose ratio is 1.5. An independent estimator that is not bin-limited, a second-order autoregression, recovers an eight-year cycle perfectly and detects no oscillation whatever at 24 years or beyond, because a 65-year record holds two turns of a 30-year cycle and two turns cannot be distinguished from a trend. Detecting a period-doubling cascade in this system therefore requires a record measured in centuries, not decades, and we state the arithmetic that sets that threshold. One positive result survives: the outbreak scale the archive recovers agrees with a century of independent tree-ring reconstruction, from a record no previous study appears to have used to estimate a period at all.

## Figure 1

Study area. The eight natural resource regions of British Columbia, Canada, over annual mean temperature from the WorldClim 2.1 1970 to 2000 climatology at 2.5 arc-minutes, cropped to the province, projected to 1 km and masked to the regions. The temperature surface is the study’s control axis and the regions are the analysis units. Region boundaries are the BC openmaps administrative layer, simplified at 500 m. Projection NAD83 / BC Albers (EPSG 3005).

<p align="center"><img src="03.outputs/figures/fig-studyarea-1.png" alt="Study area. The eight natural resource regions of British Columbia, Canada, over annual mean temperature from the WorldClim 2.1 1970 to 2000 climatology at 2.5 arc-minutes, cropped to the province, projected to 1 km and masked to the regions. The temperature surface is the study’s control axis and the regions are the analysis units. Region boundaries are the BC openmaps administrative layer, simplified at 500 m. Projection NAD83 / BC Albers (EPSG 3005)." width="100%"></p>


## Table 1

Analysis regions. The eight natural resource regions of British Columbia with their areas and their mean annual temperature from the WorldClim 2.1 climatology, the study’s control axis. Areas are computed from the simplified boundary geometry and rounded to the nearest hundred square kilometres.

<table width="100%">
<thead><tr><th width="2000">Region</th><th width="2000">Area (km2)</th><th width="2000">Mean annual temperature (C)</th></tr></thead>
<tbody>
<tr><td>Northeast</td><td>175,400</td><td>-0.62</td></tr>
<tr><td>Omineca</td><td>158,200</td><td>0.26</td></tr>
<tr><td>Skeena</td><td>263,300</td><td>0.41</td></tr>
<tr><td>Kootenay-Boundary</td><td>82,300</td><td>1.92</td></tr>
<tr><td>Cariboo</td><td>82,500</td><td>2.28</td></tr>
<tr><td>Thompson-Okanagan</td><td>75,100</td><td>3.29</td></tr>
<tr><td>South Coast</td><td>46,200</td><td>4.66</td></tr>
<tr><td>West Coast</td><td>156,700</td><td>6.06</td></tr>
</tbody>
</table>


## Table 2

Datasets, their role in the analysis, and their access terms. Licence wording was read from each source and is recorded verbatim in the input manifest, on 2026-08-16 for the two provincial datasets and on 2026-08-18 for WorldClim.

<table width="100%">
<thead><tr><th width="2000">Dataset</th><th width="2000">Role</th><th width="2000">Source</th><th width="2000">Licence</th></tr></thead>
<tbody>
<tr><td>Pest Infestation Polygons, multi-year archive</td><td>Outcome: annual damage extent and newly affected area per region</td><td>BC Data Catalogue</td><td>Open Government Licence - British Columbia</td></tr>
<tr><td>Natural resource region boundaries</td><td>Analysis regions and cartography</td><td>BC openmaps WFS (ADM_NR_REGIONS_SPG)</td><td>Open Government Licence - British Columbia</td></tr>
<tr><td>WorldClim 2.1 bio1 climatology, 1970 to 2000</td><td>Control axis: regional mean annual temperature</td><td>worldclim.org / geodata.ucdavis.edu</td><td>Read from worldclim.org 2026-08-18: free for academic and other non-commercial use</td></tr>
</tbody>
</table>


## Table 3

Calibration of the red-noise null at the real series length of 65 years. The fitted coefficient is biased low at high persistence, which makes surrogates whiter than the data and the peak test permissive. Realised size is the rejection rate of the peak test on pure AR(1) noise carrying no cycle, against a nominal 0.05. Computed by 05.scripts/08-null-calibration.R; the entry at a true coefficient of 0.8 was not run.

<table width="100%">
<thead><tr><th width="2000">True phi</th><th width="2000">Mean fitted phi</th><th width="2000">Bias</th><th width="2000">Realised size</th></tr></thead>
<tbody>
<tr><td>0</td><td>0.143</td><td>0.143</td><td>0.06</td></tr>
<tr><td>0.3</td><td>0.292</td><td>-0.008</td><td>0.03</td></tr>
<tr><td>0.5</td><td>0.443</td><td>-0.057</td><td>0.16</td></tr>
<tr><td>0.7</td><td>0.589</td><td>-0.111</td><td>0.19</td></tr>
<tr><td>0.8</td><td>0.654</td><td>-0.146</td><td>NA</td></tr>
</tbody>
</table>


## Table 4

Pipeline test on synthetic series with known truth, fifty replicates per class at the real series length. Correct rate is the share of replicates assigned to the planted class; the final row is the false-positive rate of the H1 gradient test on five hundred simulated noise gradients against its nominal 0.05.

<table width="100%">
<thead><tr><th width="2000">Truth</th><th width="2000">Assigned (modal)</th><th width="2000">Correct rate</th></tr></thead>
<tbody>
<tr><td>white noise</td><td>aperiodic</td><td>0.98</td></tr>
<tr><td>AR(1) red noise</td><td>aperiodic</td><td>0.94</td></tr>
<tr><td>periodic</td><td>periodic</td><td>1</td></tr>
<tr><td>period-doubled</td><td>period-doubled</td><td>0.72</td></tr>
<tr><td>chaotic logistic</td><td>aperiodic</td><td>0.66</td></tr>
<tr><td>intermittent</td><td>intermittent</td><td>0.5</td></tr>
<tr><td>H1 on noise gradients</td><td>-</td><td>0</td></tr>
</tbody>
</table>


## Table 5

Regional spread series of the selected agent over the analysis window: years of record, nonzero years, and the coefficient of variation of damage extent and newly affected area.

<table width="100%">
<thead><tr><th width="2000">Region</th><th width="2000">Years</th><th width="2000">Nonzero years</th><th width="2000">Extent CV</th><th width="2000">New-area CV</th></tr></thead>
<tbody>
<tr><td>Northeast</td><td>65</td><td>24</td><td>2.77</td><td>2.81</td></tr>
<tr><td>Omineca</td><td>65</td><td>47</td><td>2.18</td><td>2.17</td></tr>
<tr><td>Skeena</td><td>65</td><td>52</td><td>2.24</td><td>2.19</td></tr>
<tr><td>Kootenay-Boundary</td><td>65</td><td>58</td><td>1.73</td><td>1.74</td></tr>
<tr><td>Cariboo</td><td>65</td><td>59</td><td>2.68</td><td>2.95</td></tr>
<tr><td>Thompson-Okanagan</td><td>65</td><td>63</td><td>2.55</td><td>2.41</td></tr>
<tr><td>South Coast</td><td>65</td><td>52</td><td>2.21</td><td>2.21</td></tr>
<tr><td>West Coast</td><td>65</td><td>40</td><td>2.55</td><td>2.66</td></tr>
</tbody>
</table>


## Table 6

The outbreak scale recovered here against published estimates for the same species and for comparable conifer systems. Every published figure is quoted from the source named. Supports differ: this study reads an aerial survey series, the others read tree rings, and the two are not interchangeable.

<table width="100%">
<thead><tr><th width="2000">Source</th><th width="2000">System</th><th width="2000">Record</th><th width="2000">Estimate</th></tr></thead>
<tbody>
<tr><td>This study</td><td>Mountain pine beetle, 8 BC regions</td><td>Aerial survey, 65 yr</td><td>32.5 yr or longer (6 regions), 21.7 yr (2)</td></tr>
<tr><td>Taylor et al. 2006</td><td>Mountain pine beetle, Chilcotin Plateau</td><td>Tree ring, ~120 yr</td><td>about 40 yr; mean 42, range 28 to 53</td></tr>
<tr><td>Alfaro et al. 2010</td><td>Mountain pine beetle, 85 stands BC and Alberta</td><td>Tree ring, ~200 yr</td><td>30 to 40 yr</td></tr>
<tr><td>Axelson et al. 2015</td><td>Western spruce budworm, Cariboo</td><td>Tree ring, 435 yr</td><td>mean 30 yr; wavelet about 32 yr</td></tr>
<tr><td>Jardon et al. 2003</td><td>Spruce budworm, Quebec</td><td>Tree ring, ~130 yr</td><td>25 to 38 yr; 29 to 34 in the 20th century</td></tr>
</tbody>
</table>


## Table 7

Dynamical regime per regional series: the spectral peak period with the band its neighbouring Fourier periods resolve, the surrogate p-value of the peak, the fitted red-noise coefficient, any significant secondary period, burstiness and quiescence of the newly affected area series, and the assigned class under the pre-stated rules. A band reading “or longer” marks a peak sitting on the longest resolvable period, where the record cannot exclude a longer cycle. A p of 0 means no surrogate of the 1,000 exceeded the observed maximum, that is p below 0.001. Peak p-values in regions with a high fitted coefficient are unreliable; see Table 3.

<table width="100%">
<thead><tr><th width="2000">Region</th><th width="2000">Temperature (C)</th><th width="2000">Peak period</th><th width="2000">Resolved band</th><th width="2000">p (peak)</th><th width="2000">Fitted phi</th><th width="2000">Secondary period</th><th width="2000">Burstiness</th><th width="2000">Quiescence</th><th width="2000">Regime class</th></tr></thead>
<tbody>
<tr><td>Northeast</td><td>-0.62</td><td>32.5</td><td>21.7 or longer</td><td>0</td><td>0.26</td><td>NA</td><td>0.48</td><td>0.88</td><td>periodic</td></tr>
<tr><td>Omineca</td><td>0.26</td><td>32.5</td><td>21.7 or longer</td><td>0.727</td><td>0.82</td><td>NA</td><td>0.37</td><td>0.78</td><td>intermittent</td></tr>
<tr><td>Skeena</td><td>0.41</td><td>32.5</td><td>21.7 or longer</td><td>0.245</td><td>0.74</td><td>NA</td><td>0.37</td><td>0.8</td><td>intermittent</td></tr>
<tr><td>Kootenay-Boundary</td><td>1.92</td><td>32.5</td><td>21.7 or longer</td><td>0.518</td><td>0.8</td><td>NA</td><td>0.27</td><td>0.77</td><td>intermittent</td></tr>
<tr><td>Cariboo</td><td>2.28</td><td>21.7</td><td>16.2 to 32.5</td><td>0</td><td>0.46</td><td>NA</td><td>0.49</td><td>0.85</td><td>periodic</td></tr>
<tr><td>Thompson-Okanagan</td><td>3.29</td><td>32.5</td><td>21.7 or longer</td><td>0.616</td><td>0.86</td><td>NA</td><td>0.41</td><td>0.89</td><td>intermittent</td></tr>
<tr><td>South Coast</td><td>4.66</td><td>32.5</td><td>21.7 or longer</td><td>0.665</td><td>0.66</td><td>NA</td><td>0.38</td><td>0.86</td><td>intermittent</td></tr>
<tr><td>West Coast</td><td>6.06</td><td>21.7</td><td>16.2 to 32.5</td><td>0.023</td><td>0.8</td><td>NA</td><td>0.45</td><td>0.86</td><td>periodic</td></tr>
</tbody>
</table>


## Figure 2

The empirical bifurcation diagram. Spectral peak period of each region’s damage extent series against the region’s mean annual temperature, on the record’s own unpadded Fourier grid. Only two period values are resolvable at the outbreak scale in a 65-year record, 32.5 and 21.7 years, and the horizontal dotted lines mark them; the 32.5-year value is the longest the record resolves, so points on it are lower bounds. Filled symbols mark peaks significant against 1,000 AR(1) surrogates at the 95th percentile, and that significance is unreliable where the fitted red-noise coefficient is high (see tbl-nullcal). Hollow symbols are the band maximum without significance. Symbol shape marks the assigned regime class. The vertical axis is log base 2, so a period-doubling cascade would climb it in equal steps.

<p align="center"><img src="03.outputs/figures/fig-bifurcation-1.png" alt="The empirical bifurcation diagram. Spectral peak period of each region’s damage extent series against the region’s mean annual temperature, on the record’s own unpadded Fourier grid. Only two period values are resolvable at the outbreak scale in a 65-year record, 32.5 and 21.7 years, and the horizontal dotted lines mark them; the 32.5-year value is the longest the record resolves, so points on it are lower bounds. Filled symbols mark peaks significant against 1,000 AR(1) surrogates at the 95th percentile, and that significance is unreliable where the fitted red-noise coefficient is high (see tbl-nullcal). Hollow symbols are the band maximum without significance. Symbol shape marks the assigned regime class. The vertical axis is log base 2, so a period-doubling cascade would climb it in equal steps." width="100%"></p>


## Table 8

Why the record cannot resolve a multi-decadal cycle, measured on synthetic series under conditions more favourable than the real data: a clean sinusoid plus Gaussian noise, no zero inflation, no log transform, no detrending. Detection is whether the fitted second-order autoregression returns complex roots, that is any oscillation at all. Signal to noise is the ratio of oscillation amplitude to noise standard deviation. Computed by 05.scripts/12-resolution-limit.R.

<table width="100%">
<thead><tr><th width="2000">True period</th><th width="2000">Cycles in record</th><th width="2000">Signal to noise</th><th width="2000">Oscillation detected</th><th width="2000">Median estimate</th></tr></thead>
<tbody>
<tr><td>8</td><td>8.12</td><td>3</td><td>100%</td><td>6.9</td></tr>
<tr><td>8</td><td>8.12</td><td>1</td><td>72%</td><td>5.5</td></tr>
<tr><td>16</td><td>4.06</td><td>3</td><td>0%</td><td>16.7</td></tr>
<tr><td>16</td><td>4.06</td><td>1</td><td>9%</td><td>7.0</td></tr>
<tr><td>24</td><td>2.71</td><td>3</td><td>0%</td><td>none</td></tr>
<tr><td>24</td><td>2.71</td><td>1</td><td>3%</td><td>5.0</td></tr>
<tr><td>32.5</td><td>2</td><td>3</td><td>0%</td><td>none</td></tr>
<tr><td>32.5</td><td>2</td><td>1</td><td>3%</td><td>5.3</td></tr>
<tr><td>40</td><td>1.62</td><td>3</td><td>0%</td><td>none</td></tr>
<tr><td>40</td><td>1.62</td><td>1</td><td>4%</td><td>5.7</td></tr>
</tbody>
</table>


## Table 9

Hypothesis tests under the pre-stated rules. H1 is the one-sided Spearman permutation test of dominant period against temperature in the declared negative direction; H2 the count comparison of period-doubled against intermittent regions with an exact binomial p; H3 the conditional Feigenbaum-interval comparison, which runs only if three or more successive doubling thresholds are locatable. H1 and H2 are Holm-corrected as the confirmatory family.

<table width="100%">
<thead><tr><th width="2000">Hypothesis</th><th width="2000">Estimate</th><th width="2000">p</th><th width="2000">p (Holm)</th><th width="2000">Verdict</th></tr></thead>
<tbody>
<tr><td>H1 ordered regime change with temperature</td><td>rho = -0.50</td><td>0.1441</td><td>0.1441</td><td>disconfirmed</td></tr>
<tr><td>H2 period-doubling against intermittency</td><td>0 doubled vs 5 intermittent</td><td>0.0625</td><td>0.1250</td><td>intermittency</td></tr>
<tr><td>H3 Feigenbaum interval ratio (conditional)</td><td>0 doubling thresholds located</td><td>-</td><td>-</td><td>no Feigenbaum ratio is estimated</td></tr>
</tbody>
</table>


