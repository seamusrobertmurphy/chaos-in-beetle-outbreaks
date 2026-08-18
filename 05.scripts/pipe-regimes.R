# GENERATED FILE. Do not edit.
# Written from 01.manuscript/manuscript.qmd by the pipe-purl chunk.
# Edit the chunk in the manuscript and regenerate; edits here are lost.
# Run from the repository root.

# Classify each region's real series and write the regime table and the
# series summary. Runs only after the pipeline test has been written, so no
# real statistic precedes the synthetic check.
local({
  root <- if (file.exists("01.manuscript")) normalizePath(".") else normalizePath("..")
  derived <- file.path(root, "02.inputs", "derived")
  tables <- file.path(root, "03.outputs", "tables")
  out <- file.path(tables, "regime-classification.csv")
  if (file.exists(out)) return(invisible(NULL))
  if (!file.exists(file.path(tables, "pipeline-test.csv")))
    return(invisible(NULL))
  source(file.path(root, "05.scripts", "pipe-lib.R"))
  ser <- utils::read.csv(file.path(derived, "regional-series.csv"),
                         stringsAsFactors = FALSE)
  reg <- sf::st_transform(sf::st_read(file.path(derived, "bc-nr-regions.geojson"),
                                      quiet = TRUE), 3005)
  reg$name <- gsub(" Natural Resource Region", "", reg$REGION_NAME)
  tm <- terra::rast(file.path(derived, "bc-temperature.tif"))
  temp <- terra::extract(tm, terra::vect(reg), fun = mean, na.rm = TRUE)[, 2]
  cls <- lapply(seq_len(nrow(reg)), function(i) {
    s <- ser[ser$region == reg$name[i], ]
    s <- s[order(s$year), ]
    k <- classify_series(s$extent_km2, s$new_km2, seed = i)
    data.frame(Region = reg$name[i], `Temperature (C)` = round(temp[i], 2),
               `Peak period` = round(k$dominant, 1),
               `Resolved band` = if (k$band_edge)
                 sprintf("%.1f or longer", k$band_lo) else
                 sprintf("%.1f to %.1f", k$band_lo, k$band_hi),
               `p (peak)` = round(k$p_peak, 3),
               `Fitted phi` = round(k$phi, 2),
               `Secondary period` = ifelse(is.na(k$second), NA,
                                           round(k$second, 1)),
               Burstiness = round(k$burstiness, 2),
               Quiescence = round(k$quiescence, 2),
               `Regime class` = k$class, check.names = FALSE)
  })
  rc <- do.call(rbind, cls)
  rc <- rc[order(rc$`Temperature (C)`), ]
  utils::write.csv(rc, out, row.names = FALSE)
  su <- lapply(split(ser, ser$region), function(s) data.frame(
    Region = s$region[1], Years = nrow(s),
    `Nonzero years` = sum(s$extent_km2 > 0),
    `Extent CV` = round(stats::sd(s$extent_km2) / max(mean(s$extent_km2),
                                                      1e-9), 2),
    `New-area CV` = round(stats::sd(s$new_km2) / max(mean(s$new_km2),
                                                     1e-9), 2),
    check.names = FALSE))
  su <- do.call(rbind, su)
  su <- su[match(rc$Region, su$Region), ]
  utils::write.csv(su, file.path(tables, "series-summary.csv"),
                   row.names = FALSE)
})
