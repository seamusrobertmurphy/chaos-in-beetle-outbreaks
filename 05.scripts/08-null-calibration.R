# HAND-WRITTEN calibration tooling, not generated from the manuscript. Written
# 2026-08-17 at the amendment, and documented in 05.scripts/README.md.
#
# Measures two properties of the red-noise null the regime classifier uses, so
# that the Methods report numbers computed from saved code rather than
# assertions. Writes 03.outputs/tables/null-calibration.csv.
#
#   1. Recovery of robust_phi(): the fitted AR(1) coefficient against the truth.
#      A downward bias makes surrogates whiter than the data, which makes the
#      peak test permissive rather than conservative.
#   2. Realised size of the peak test on pure AR(1) noise carrying no cycle.
#      Nominal size is 0.05; anything above it is a false-positive rate the
#      manuscript must disclose.
#
# Run from the repository root: Rscript 05.scripts/08-null-calibration.R

source(file.path("05.scripts", "pipe-lib.R"))

N <- 65        # the real series length
NREP_PHI <- 300
NREP_SIZE <- 200
NSUR <- 400
PHIS <- c(0, 0.3, 0.5, 0.7, 0.8)

set.seed(11)

sim <- function(phi, n = N) {
  if (phi == 0) as.numeric(scale(stats::rnorm(n)))
  else as.numeric(scale(stats::arima.sim(list(ar = phi), n)))
}

rows <- lapply(PHIS, function(p) {
  est <- replicate(NREP_PHI, robust_phi(sim(p)))
  # Realised size: reject when the observed band maximum beats 95 percent of
  # surrogate maxima, on data containing no cycle at all.
  rej <- if (p <= 0.7) {
    mean(replicate(NREP_SIZE, {
      z <- sim(p)
      ob <- spec_band(z)
      ph <- robust_phi(z)
      sur <- replicate(NSUR, spec_band(sim(ph))$pow)
      mean(apply(sur, 2, max) >= max(ob$pow)) < 0.05
    }))
  } else NA_real_
  data.frame(`True phi` = p,
             `Mean fitted phi` = round(mean(est), 3),
             Bias = round(mean(est) - p, 3),
             `Realised size` = ifelse(is.na(rej), NA, round(rej, 3)),
             check.names = FALSE)
})

out <- do.call(rbind, rows)
dir.create(file.path("03.outputs", "tables"), showWarnings = FALSE,
           recursive = TRUE)
utils::write.csv(out, file.path("03.outputs", "tables",
                                "null-calibration.csv"), row.names = FALSE)
print(out)
cat("\nNominal size is 0.05. Sizes above it are false-positive rates.\n")
