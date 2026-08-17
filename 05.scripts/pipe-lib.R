# GENERATED FILE. Do not edit.
# Written from 01.manuscript/manuscript.qmd by the pipe-purl chunk.
# Edit the chunk in the manuscript and regenerate; edits here are lost.
# Run from the repository root.

# The regime classifier shared by the synthetic test and the real analysis,
# written out by pipe-purl and sourced by both, so the test exercises exactly
# the code the claims rest on. Statistics and thresholds are the pre-stated
# rules from the Methods.
prep_series <- function(x) {
  z <- log10(x + 0.01)
  as.numeric(scale(stats::residuals(stats::lm(z ~ seq_along(z)))))
}
spec_band <- function(z) {
  sp <- stats::spec.pgram(z, spans = 3, plot = FALSE, detrend = TRUE)
  per <- 1 / sp$freq
  keep <- per >= 2 & per <= length(z) / 2
  list(per = per[keep], pow = sp$spec[keep])
}
robust_phi <- function(z) {
  # Fit the AR(1) background to the log periodogram by a median criterion, so
  # narrow spectral peaks are ignored as outliers rather than absorbed. A
  # direct AR fit to the series soaks long-period cycles into the background
  # and masks exactly the peaks the study is looking for; the synthetic test
  # caught that and forced this fit.
  sp <- stats::spec.pgram(z, plot = FALSE, detrend = TRUE)
  f <- sp$freq; obs <- pmax(sp$spec, 1e-12)
  best <- 0; bestcost <- Inf
  for (phi in seq(0, 0.9, 0.02)) {
    S <- (1 - phi^2) / (1 - 2 * phi * cos(2 * pi * f) + phi^2)
    r <- log(obs) - log(S)
    cost <- stats::median(abs(r - stats::median(r)))
    if (cost < bestcost) { bestcost <- cost; best <- phi }
  }
  best
}
classify_series <- function(extent, newarea, nsur = 1000, seed = 1) {
  set.seed(seed)
  z <- prep_series(extent)
  ob <- spec_band(z)
  phi <- robust_phi(z)
  sur <- replicate(nsur, {
    s <- spec_band(as.numeric(scale(stats::arima.sim(list(ar = phi),
                                                     length(z)))))
    s$pow
  })
  p_peak <- mean(apply(sur, 2, max) >= max(ob$pow))
  binsig <- ob$pow > apply(sur, 1, stats::quantile, probs = 0.95)
  dom <- ob$per[which.max(ob$pow)]
  sig_pers <- ob$per[binsig]
  second <- NA_real_
  doubled <- FALSE
  if (p_peak < 0.05 && length(sig_pers) >= 2) {
    rat <- outer(sig_pers, sig_pers, "/")
    pair <- which(rat >= 1.75 & rat <= 2.25, arr.ind = TRUE)
    if (nrow(pair)) {
      doubled <- TRUE
      second <- max(sig_pers[pair[, 1]])
    }
  }
  B <- (stats::sd(newarea) - mean(newarea)) /
       (stats::sd(newarea) + mean(newarea) + 1e-12)
  quiet <- mean(newarea < 0.1 * max(newarea, na.rm = TRUE))
  cls <- if (p_peak < 0.05 && doubled) "period-doubled"
    else if (p_peak < 0.05) "periodic"
    else if (B > 0.25 && quiet > 0.5) "intermittent"
    else "aperiodic"
  list(dominant = dom, p_peak = p_peak, second = second,
       burstiness = B, quiescence = quiet, class = cls)
}
h1_test <- function(period, temp, nperm = 19999, seed = 2) {
  set.seed(seed)
  obs <- suppressWarnings(stats::cor(period, temp, method = "spearman"))
  perm <- replicate(nperm, suppressWarnings(
    stats::cor(period, sample(temp), method = "spearman")))
  list(rho = obs, p = (sum(perm <= obs) + 1) / (nperm + 1))
}
