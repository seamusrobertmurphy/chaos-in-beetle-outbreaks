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
