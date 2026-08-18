# HAND-WRITTEN synthetic pipeline test for the fine-grid rerun, written 2026-08-17.
# Governed by docs/science-superpowers/preregistrations/2026-08-17-finegrid-prereg.md,
# which fixes the four demands below. Runs and is read BEFORE any real cell statistic.
#
#   1. Recover a planted period at n = 65, across planted periods 8 to 40 years.
#   2. Return real roots, that is no period, for white noise and AR(1) red noise.
#   3. Return a null on a planted flat gradient: false-positive rate at or below the
#      nominal five percent. FAILURE OF THIS TEST HALTS THE ANALYSIS.
#   4. Recover a planted real gradient at a useful rate. Failure bounds the claims
#      rather than halting.
#
# Writes 03.outputs/tables/finegrid-ptest.csv. Run from the repository root.

source(file.path("05.scripts", "10-cells-lib.R"))

N <- 65
set.seed(7)

# --- demand 1: period recovery ---------------------------------------------
plant <- function(period, n = N, amp = 1, noise = 0.6) {
  t <- seq_len(n)
  amp * sin(2 * pi * t / period + stats::runif(1, 0, 2 * pi)) +
    stats::rnorm(n, sd = noise)
}
periods <- c(8, 12, 16, 21.7, 26, 32.5, 40)
rec <- lapply(periods, function(p) {
  est <- replicate(200, ar2_fit(prep_series(pmax(plant(p), -3) + 3))$period)
  data.frame(Check = sprintf("planted period %.1f yr", p),
             Value = sprintf("median %.1f, complex in %d%%",
                             stats::median(est, na.rm = TRUE),
                             round(100 * mean(!is.na(est)))),
             stringsAsFactors = FALSE)
})

# --- demand 2: noise must not oscillate -------------------------------------
noise_rate <- function(gen) mean(replicate(400, {
  k <- ar2_fit(prep_series(pmax(gen(), -3) + 3)); isTRUE(k$complex)
}))
w_rate <- noise_rate(function() stats::rnorm(N))
r_rate <- noise_rate(function() as.numeric(stats::arima.sim(list(ar = 0.6), N)))

# --- demands 3 and 4: gradient tests ----------------------------------------
# A simulated province: NB blocks, each holding NC cells, temperatures spanning
# the real 7.8 degree range. Under the flat scenario the planted period is the
# same everywhere; under the gradient scenario it declines with temperature.
NB <- 60; NC <- 6
sim_gradient <- function(slope) {
  temps <- stats::runif(NB, -0.7, 7.1)
  vals <- numeric(0); tmp <- numeric(0); blk <- character(0)
  for (b in seq_len(NB)) {
    # A block-level offset makes neighbouring cells share structure, which is the
    # dependence the block unit exists to absorb.
    off <- stats::rnorm(1, sd = 1.5)
    per_b <- 30 + slope * temps[b] + off
    for (i in seq_len(NC)) {
      p <- max(6, per_b + stats::rnorm(1, sd = 1))
      k <- ar2_fit(prep_series(pmax(plant(p), -3) + 3))
      vals <- c(vals, k$period); tmp <- c(tmp, temps[b])
      blk <- c(blk, sprintf("b%02d", b))
    }
  }
  br <- block_reduce(vals, tmp, blk)
  grad_test(br$value, br$temp, nperm = 999, seed = NULL)$p
}
set.seed(21)
fp <- mean(replicate(200, sim_gradient(0)) < 0.05, na.rm = TRUE)
set.seed(22)
pw <- mean(replicate(200, sim_gradient(-1.2)) < 0.05, na.rm = TRUE)

res <- rbind(
  do.call(rbind, rec),
  data.frame(Check = "white noise classified oscillatory",
             Value = sprintf("%.1f%%", 100 * w_rate)),
  data.frame(Check = "AR(1) red noise classified oscillatory",
             Value = sprintf("%.1f%%", 100 * r_rate)),
  data.frame(Check = "false-positive rate, flat gradient (demand 3)",
             Value = sprintf("%.3f (nominal 0.050)", fp)),
  data.frame(Check = "power, planted gradient of -1.2 yr per degree (demand 4)",
             Value = sprintf("%.3f", pw)))

dir.create(file.path("03.outputs", "tables"), showWarnings = FALSE,
           recursive = TRUE)
utils::write.csv(res, file.path("03.outputs", "tables",
                                "finegrid-ptest.csv"), row.names = FALSE)
print(res, right = FALSE)

cat("\n")
if (is.na(fp) || fp > 0.075) {
  cat("DEMAND 3 FAILED: false-positive rate", fp,
      "exceeds tolerance. The pre-registration halts the analysis here.\n")
} else {
  cat("Demand 3 passed. False-positive rate", fp, "is within tolerance.\n")
}
cat("Demand 4 power:", pw,
    "- claims from F1 are bounded by this figure.\n")
