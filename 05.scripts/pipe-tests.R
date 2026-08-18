# GENERATED FILE. Do not edit.
# Written from 01.manuscript/manuscript.qmd by the pipe-purl chunk.
# Edit the chunk in the manuscript and regenerate; edits here are lost.
# Run from the repository root.

# The confirmatory tests under the pre-stated rules, computed from the saved
# regime table and written as the hypothesis-tests table the prose reads.
local({
  root <- if (file.exists("01.manuscript")) normalizePath(".") else normalizePath("..")
  tables <- file.path(root, "03.outputs", "tables")
  out <- file.path(tables, "hypothesis-tests.csv")
  if (file.exists(out)) return(invisible(NULL))
  source(file.path(root, "05.scripts", "pipe-lib.R"))
  rc <- utils::read.csv(file.path(tables, "regime-classification.csv"),
                        stringsAsFactors = FALSE, check.names = FALSE)
  if (stats::sd(rc$`Peak period`) == 0) {
    # The degenerate flat diagram: every region shares one peak period, the
    # rank correlation is undefined, and H0 stands by construction.
    h1 <- list(rho = NA_real_, p = NA_real_)
    h1_est <- sprintf("rho undefined: peak period %.1f years in every region",
                      rc$`Peak period`[1])
  } else {
    h1 <- h1_test(rc$`Peak period`, rc$`Temperature (C)`)
    h1_est <- sprintf("rho = %.2f", h1$rho)
  }
  D <- sum(rc$`Regime class` == "period-doubled")
  I <- sum(rc$`Regime class` == "intermittent")
  h2_p <- if (D + I > 0) stats::binom.test(D, D + I)$p.value else NA
  h2_v <- if (D >= 2 && D > I) "doubling" else
    if (I >= 2 && I > D) "intermittency" else "inconclusive"
  # Attainability of H2, computed rather than asserted. With few informative
  # regions the exact binomial cannot reach 0.05 whatever the split, and a
  # test that cannot reach its own threshold is not a test. This is reported
  # in the results table so the reader sees it beside the p-value.
  h2_min <- if (D + I > 0)
    stats::binom.test(0, D + I)$p.value else NA_real_
  h2_attain <- if (is.na(h2_min)) "no informative regions" else
    sprintf("minimum attainable p = %.4f on %d informative regions",
            h2_min, D + I)
  ps <- c(h1$p, h2_p)
  holm <- rep(NA_real_, 2)
  ok <- !is.na(ps)
  holm[ok] <- stats::p.adjust(ps[ok], "holm")
  h1_v <- if (!is.na(holm[1]) && holm[1] < 0.05) "confirmed" else
    "disconfirmed"
  ord <- rc[order(rc$`Temperature (C)`), ]
  rat <- ord$`Peak period`[-1] / ord$`Peak period`[-nrow(ord)]
  n_thr <- sum(rat >= 1.75 & rat <= 2.25 | rat >= 1/2.25 & rat <= 1/1.75)
  h3_cond <- if (n_thr >= 3) "met" else "not met"
  h3_v <- if (n_thr >= 3) "computed" else
    "no Feigenbaum ratio is estimated"
  res <- data.frame(
    hypothesis = c("H1", "H2", "H3"),
    label = c("H1 ordered regime change with temperature",
              "H2 period-doubling against intermittency",
              "H3 Feigenbaum interval ratio (conditional)"),
    estimate = c(h1_est,
                 sprintf("%d doubled vs %d intermittent", D, I),
                 sprintf("%d doubling thresholds located", n_thr)),
    p = c(h1$p, h2_p, NA),
    p_holm = c(holm, NA),
    verdict = c(h1_v, h2_v, h3_v),
    condition = c(NA, h2_attain, h3_cond))
  utils::write.csv(res, out, row.names = FALSE)
})
