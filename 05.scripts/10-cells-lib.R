# HAND-WRITTEN analysis tooling for the fine-grid rerun, written 2026-08-17 and
# governed by docs/science-superpowers/preregistrations/2026-08-17-finegrid-prereg.md.
# Shared by the synthetic test and the real analysis, so the test exercises exactly
# the code the claims rest on.
#
# The regional analysis estimated a period from a smoothed periodogram, whose bin
# grid at n = 65 offers only two values at the outbreak scale. This estimator is a
# second-order autoregression instead, the established route to a regime label from
# a short annual ecological series (Turchin and Taylor 1992) and the parameterisation
# on which the microtine gradient results rest (Stenseth et al. 1996). Its period is
# continuous and not tied to any Fourier bin.

# Identical preprocessing to the regional pipeline, so the two analyses differ in
# unit and estimator and not in preparation.
prep_series <- function(x) {
  z <- log10(x + 0.01)
  as.numeric(scale(stats::residuals(stats::lm(z ~ seq_along(z)))))
}

# Fit z_t = a1 z_(t-1) + a2 z_(t-2) + e by OLS. Roots are complex, and the cell
# oscillates, iff a1^2 + 4 a2 < 0; the characteristic period then follows.
ar2_fit <- function(z) {
  n <- length(z)
  if (n < 12 || !is.finite(stats::sd(z)) || stats::sd(z) == 0)
    return(list(a1 = NA_real_, a2 = NA_real_, period = NA_real_,
                complex = NA))
  y <- z[3:n]; x1 <- z[2:(n - 1)]; x2 <- z[1:(n - 2)]
  cf <- tryCatch(stats::coef(stats::lm(y ~ x1 + x2 - 1)),
                 error = function(e) c(NA_real_, NA_real_))
  a1 <- unname(cf[1]); a2 <- unname(cf[2])
  if (is.na(a1) || is.na(a2))
    return(list(a1 = a1, a2 = a2, period = NA_real_, complex = NA))
  disc <- a1^2 + 4 * a2
  cx <- disc < 0 && a2 < 0
  per <- NA_real_
  if (cx) {
    arg <- a1 / (2 * sqrt(-a2))
    if (arg > -1 && arg < 1) per <- 2 * pi / acos(arg)
  }
  list(a1 = a1, a2 = a2, period = per, complex = cx)
}

# Blocks are built from geometry alone, before any temperature or outcome value is
# joined, as the pre-registration requires.
block_of <- function(x, y, size = 100000) {
  paste(floor(x / size), floor(y / size), sep = "_")
}

# Primary test unit is the block. Each block contributes the median of its included
# cells' outcome and the mean of their temperatures.
block_reduce <- function(cell_val, cell_temp, blk, min_cells = 3) {
  ok <- is.finite(cell_val) & is.finite(cell_temp)
  cell_val <- cell_val[ok]; cell_temp <- cell_temp[ok]; blk <- blk[ok]
  n <- tapply(cell_val, blk, length)
  keep <- names(n)[n >= min_cells]
  if (!length(keep)) return(data.frame(block = character(0), value = numeric(0),
                                       temp = numeric(0), n = integer(0)))
  data.frame(block = keep,
             value = as.numeric(tapply(cell_val, blk, stats::median)[keep]),
             temp  = as.numeric(tapply(cell_temp, blk, mean)[keep]),
             n     = as.integer(n[keep]),
             stringsAsFactors = FALSE)
}

# One-sided Spearman permutation test in the declared negative direction, at the
# block unit. Permuting temperature across blocks is what makes the test respect
# the spatial dependence among neighbouring cells.
grad_test <- function(value, temp, nperm = 19999, seed = 3) {
  if (length(value) < 4)
    return(list(rho = NA_real_, p = NA_real_, n = length(value)))
  set.seed(seed)
  obs <- suppressWarnings(stats::cor(value, temp, method = "spearman"))
  perm <- replicate(nperm, suppressWarnings(
    stats::cor(value, sample(temp), method = "spearman")))
  list(rho = obs, p = (sum(perm <= obs) + 1) / (nperm + 1), n = length(value))
}
