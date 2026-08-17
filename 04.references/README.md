# Reference manifest

One row per source, recording what it is, whether it may be cited, and whether it has been
read. PDFs are not committed.

Every entry in `references.bib` is verified against CrossRef by DOI content negotiation
before it is added; entries are taken from the registry, not from memory. Hand-entered
entries, where no DOI exists, are flagged as such in a comment.

A preprint is distinguished from a peer-reviewed version. A claim about another paper that
carries weight in the manuscript requires the paper to have been opened and the quotation
checked against it.

| Key | Source | Read | Citable | Notes |
|---|---|---|---|---|
| Perevaryukha_2016 | Biophysics 61(2):334-341, DOI 10.1134/S0006350916020147, verified via CrossRef 2026-08-16 | Read in full 2026-08-16 | Yes | Hybrid continuous-event model of a psyllid outbreak (Cardiaspina albitextura, Australia). Purely theoretical, no data fitting; empirical anchor is Clark 1964. Outbreak produced by threshold equilibria and a backward tangent bifurcation; low-density fluctuation is transient chaos on a Cantor repeller. States explicitly the behaviour differs from the Feigenbaum quadratic-map scenario. PDF in `literature/`, not committed. |
| Perevaryukha_2019 | Cybernetics and Systems Analysis 55(1):141-152, DOI 10.1007/s10559-019-00119-6, verified via CrossRef 2026-08-16 | Read in full 2026-08-16 | Yes | Delay differential equation models of spruce budworm sawtooth outbreaks in New Brunswick, Quebec, Ontario. Data appear only as digitised plots from public reports (ESTR 2014; Blais 1961). Sawtooth damping modelled as a transient mode with two delays, no bifurcation at damping; notes interprovincial asynchrony against the Moran effect and argues a KPP travelling-wave spread model is unrealistic for moths. States its chaotic dynamics are not strange attractors and not the Feigenbaum cascade. PDF in `literature/`, not committed. |
| May_1976 | Nature 261:459-467, DOI 10.1038/261459a0, verified via CrossRef 2026-08-16 | Not read | General attribution only | Cited as the canonical statement that simple discrete population maps produce period doubling and chaos. No load-bearing claim rests on it. |
| Feigenbaum_1978 | Journal of Statistical Physics 19(1):25-52, DOI 10.1007/BF01020332, verified via CrossRef 2026-08-16 | Not read | General attribution only | Cited as the source of the universal period-doubling constant 4.669. No load-bearing claim rests on it. |
| Ludwig_1978 | Journal of Animal Ecology 47(1):315-332, DOI 10.2307/3939, verified via CrossRef 2026-08-16 | Not read | General attribution only | Cited as the classic qualitative outbreak model of spruce budworm. Also cited by both Perevaryukha papers. No load-bearing claim rests on it. |
| Costantino_1997 | Science 275(5298):389-391, DOI 10.1126/science.275.5298.389, verified via CrossRef 2026-08-16 | Not read | General attribution only | Cited as the laboratory demonstration of chaotic dynamics in beetle (Tribolium) populations under demographic manipulation. Must be read before any claim beyond that attribution enters the manuscript. |
| Fick_2017 | International Journal of Climatology 37(12):4302-4315, DOI 10.1002/joc.5086, verified via CrossRef 2026-08-16 | Not read | General attribution only | Data citation for WorldClim 2 climate surfaces, held as the alternative temperature source; its server was unreachable 2026-08-16. |
| Karger_2017 | Scientific Data 4:170122, DOI 10.1038/sdata.2017.122, verified via CrossRef 2026-08-16 | Not read | General attribution only | Data citation for CHELSA climatologies, the temperature surface in use. |
