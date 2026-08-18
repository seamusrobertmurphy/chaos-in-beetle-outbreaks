# Scripts

**Everything in this directory is generated.** All code that derives data lives in
`01.manuscript/manuscript.qmd`, in the `Analysis pipeline` section, and is written out here
by the `pipe-purl` chunk so that long jobs can be run from a terminal without rendering the
whole document.

Edit the chunk in the manuscript and regenerate. Edits made here are lost on the next
regeneration, and the two copies would otherwise drift with the paper reporting numbers
produced by code that is not the code in the repository.

`04-build-readme.R` is the exception: it is repository tooling rather than analysis, and it
extracts the title, abstract, figures and tables from the rendered manuscript to build the
root README.

Any phase that must run before the framing gate, and so before the manuscript it would
otherwise be generated from, is hand-written in its own numbered block with a distinct
prefix, documented here in a table, and never carried into the manuscript by copying: it is
rewritten into the pipeline or it is reported as preliminary work and left here.
| `05-review-search.py` | prior-work survey | Semantic Scholar search and citation chasing per the frozen review protocol. |
| `06-review-screen.py` | prior-work survey | Mechanical screen with per-record exclusion reasons. |
| `07-review-counts.py` | prior-work survey | Every count quoted in the survey document, re-runnable. |
| `08-null-calibration.R` | amendment | Bias of the red-noise fit and realised size of the peak test. |
| `09-cells-series.R` | fine-grid rerun | Builds 12 km cell-year series. **Run three years and stopped**; the analysis it feeds was halted at its synthetic test. Retained so a future design can obtain the sample count cheaply. |
| `10-cells-lib.R` | fine-grid rerun | AR(2) regime estimator, spatial blocking and the block-level gradient test. |
| `11-cells-ptest.R` | fine-grid rerun | The mandatory synthetic test. **It failed, and halted the analysis.** |
| `12-resolution-limit.R` | fine-grid rerun | Diagnoses why: 65 annual points cannot support an estimate of a 30-year cycle by either estimator family. |
