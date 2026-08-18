# HAND-WRITTEN diagnostic, written 2026-08-17. Governed by
# docs/science-superpowers/preregistrations/2026-08-17-finegrid-prereg.md, whose
# synthetic test this script explains: the fine-grid rerun failed its mandatory
# pipeline test, and this measures why.
#
# The question it answers is not about this archive but about any annual record of
# this length. Can a 65-point annual series support an estimate of a 30-year cycle,
# by the two estimator families the study has used?
#
# Conditions are deliberately generous: a clean sinusoid plus Gaussian noise, no
# zero inflation, no log transform, no detrending, no survey error. Whatever fails
# here fails worse on real data.
#
# Writes 03.outputs/tables/resolution-limit.csv. Run from the repository root.

source(file.path("05.scripts", "10-cells-lib.R"))

N <- 65
NREP <- 300
PERIODS <- c(8, 16, 24, 32.5, 40)
SNRS <- c(3, 1)

set.seed(5)

series <- function(period, snr, n = N) {
  t <- seq_len(n)
  as.numeric(scale(sin(2 * pi * t / period + stats::runif(1, 0, 2 * pi)) +
                     stats::rnorm(n, sd = 1 / snr)))
}

rows <- list()
for (p in PERIODS) {
  for (s in SNRS) {
    est <- replicate(NREP, ar2_fit(series(p, s))$period)
    ok <- !is.na(est)
    rows[[length(rows) + 1]] <- data.frame(
      `True period` = p,
      `Signal to noise` = s,
      `Oscillation detected` = sprintf("%.0f%%", 100 * mean(ok)),
      `Median estimate` = if (any(ok))
        sprintf("%.1f", stats::median(est[ok])) else "none",
      check.names = FALSE)
  }
}
res <- do.call(rbind, rows)

# How much of a signal the pipeline's linear detrend removes, which is the
# secondary mechanism: a cycle with few turns in the record looks like a trend.
t <- seq_len(N)
retained <- vapply(PERIODS, function(p) {
  z <- sin(2 * pi * t / p)
  stats::var(stats::residuals(stats::lm(z ~ t))) / stats::var(z)
}, 0)
det <- data.frame(`True period` = PERIODS, `Signal to noise` = NA,
                  `Oscillation detected` = "detrend check",
                  `Median estimate` = sprintf("%.0f%% of variance retained",
                                              100 * retained),
                  check.names = FALSE)

out <- rbind(res, det)
dir.create(file.path("03.outputs", "tables"), showWarnings = FALSE,
           recursive = TRUE)
utils::write.csv(out, file.path("03.outputs", "tables",
                                "resolution-limit.csv"), row.names = FALSE)
print(res, right = FALSE)
cat("\nCycles present in the record at each period:\n")
print(data.frame(period = PERIODS, cycles = round(N / PERIODS, 2)),
      row.names = FALSE)
cat("\nVariance retained after linear detrending:\n")
print(data.frame(period = PERIODS, retained = sprintf("%.0f%%", 100 * retained)),
      row.names = FALSE)
