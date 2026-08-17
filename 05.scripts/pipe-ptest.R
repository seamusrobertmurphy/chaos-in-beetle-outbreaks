# GENERATED FILE. Do not edit.
# Written from 01.manuscript/manuscript.qmd by the pipe-purl chunk.
# Edit the chunk in the manuscript and regenerate; edits here are lost.
# Run from the repository root.

# The synthetic pipeline test, run and read before any real statistic.
local({
  root <- if (file.exists("01.manuscript")) normalizePath(".") else normalizePath("..")
  tables <- file.path(root, "03.outputs", "tables")
  out <- file.path(tables, "pipeline-test.csv")
  if (file.exists(out)) return(invisible(NULL))
  source(file.path(root, "05.scripts", "pipe-lib.R"))
  N <- 60; reps <- 50
  set.seed(11)
  gen <- list(
    `white noise` = function() abs(stats::rnorm(N, 2, 1)),
    `AR(1) red noise` = function()
      abs(as.numeric(stats::arima.sim(list(ar = 0.6), N))) + 0.5,
    periodic = function()
      exp(1.2 * sin(2 * pi * seq_len(N) / 8) + stats::rnorm(N, 0, 0.4)),
    `period-doubled` = function()
      exp(1.1 * sin(2 * pi * seq_len(N) / 16) +
          0.8 * sin(2 * pi * seq_len(N) / 8) + stats::rnorm(N, 0, 0.4)),
    `chaotic logistic` = function() {
      x <- numeric(N); x[1] <- stats::runif(1, 0.2, 0.8)
      for (i in 2:N) x[i] <- 3.9 * x[i - 1] * (1 - x[i - 1])
      100 * x + stats::rnorm(N, 0, 1)
    },
    intermittent = function() {
      x <- stats::runif(N, 0, 0.5)
      s <- 1
      while (s < N) {
        s <- s + stats::rpois(1, 9) + 3
        if (s < N) { idx <- s:min(s + sample(1:3, 1), N)
          x[idx] <- stats::runif(length(idx), 40, 100) }
      }
      x
    })
  res <- lapply(names(gen), function(g) {
    cl <- vapply(seq_len(reps), function(i) {
      x <- pmax(gen[[g]](), 0)
      classify_series(x, x, nsur = 300, seed = i)$class
    }, "")
    truth_class <- switch(g, periodic = "periodic",
                          `period-doubled` = "period-doubled",
                          intermittent = "intermittent",
                          `chaotic logistic` = "aperiodic", "aperiodic")
    data.frame(Truth = g,
               `Assigned (modal)` = names(sort(-table(cl)))[1],
               `Correct rate` = round(mean(cl == truth_class), 2),
               check.names = FALSE)
  })
  set.seed(12)
  fp <- mean(replicate(500, {
    doms <- vapply(1:8, function(i) {
      z <- prep_series(abs(stats::rnorm(N, 2, 1)))
      s <- spec_band(z); s$per[which.max(s$pow)]
    }, 0)
    h1_test(doms, stats::rnorm(8), nperm = 499)$p < 0.05
  }))
  res[[length(res) + 1]] <- data.frame(Truth = "H1 on noise gradients",
                                       `Assigned (modal)` = "-",
                                       `Correct rate` = round(fp, 3),
                                       check.names = FALSE)
  utils::write.csv(do.call(rbind, res), out, row.names = FALSE)
})
