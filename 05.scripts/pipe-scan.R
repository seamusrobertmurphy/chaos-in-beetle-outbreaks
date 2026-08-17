# GENERATED FILE. Do not edit.
# Written from 01.manuscript/manuscript.qmd by the pipe-purl chunk.
# Edit the chunk in the manuscript and regenerate; edits here are lost.
# Run from the repository root.

# Unpack the survey archive and aggregate it: polygon count and mapped area
# per species code and capture year, one SQLite pass over the attribute
# table, no geometry read. From the aggregate, apply the two pre-stated
# counting rules: the analysis window (longest contiguous run of years with
# at least 200 polygons of any agent) and the agent (IB-prefixed code with
# damage in the most window years, ties by total area).
local({
  root <- if (file.exists("01.manuscript")) normalizePath(".") else normalizePath("..")
  inputs <- file.path(root, "02.inputs")
  derived <- file.path(inputs, "derived")
  out <- file.path(derived, "agent-choice.csv")
  if (file.exists(out)) return(invisible(NULL))
  gdb <- file.path(inputs, "survey", "pest_infestation_poly.gdb")
  if (!dir.exists(gdb))
    utils::unzip(file.path(inputs, "survey", "pest_infestation_poly.zip"),
                 exdir = file.path(inputs, "survey"))
  scan_csv <- file.path(derived, "agent-scan.csv")
  if (!file.exists(scan_csv)) {
    ogr <- Sys.which("ogr2ogr")
    if (ogr == "") ogr <- "/opt/local/bin/ogr2ogr"
    system2(ogr, c("-f", "CSV", scan_csv, gdb, "-dialect", "SQLITE", "-sql",
                   paste("\"SELECT PEST_SPECIES_CODE AS code,",
                         "CAPTURE_YEAR AS yr, COUNT(*) AS n,",
                         "SUM(AREA_HA) AS ha FROM pest_infestation_poly",
                         "GROUP BY PEST_SPECIES_CODE, CAPTURE_YEAR\"")))
  }
  sc <- utils::read.csv(scan_csv, stringsAsFactors = FALSE)
  yr_tot <- stats::aggregate(n ~ yr, sc, sum)
  full <- sort(yr_tot$yr[yr_tot$n >= 200])
  runs <- split(full, cumsum(c(1, diff(full) != 1)))
  win <- runs[[which.max(lengths(runs))]]
  ib <- sc[grepl("^IB", sc$code) & sc$yr %in% win & sc$ha > 0, ]
  sc_ag <- merge(stats::aggregate(yr ~ code, ib, function(v) length(unique(v))),
                 stats::aggregate(ha ~ code, ib, sum))
  sc_ag <- sc_ag[order(-sc_ag$yr, -sc_ag$ha), ]
  lut <- utils::read.csv(file.path(derived, "agent-code-lookup.csv"),
                         stringsAsFactors = FALSE)
  choice <- data.frame(code = sc_ag$code[1],
                       common_name = lut$common_name[match(sc_ag$code[1],
                                                           lut$code)],
                       years_recorded = sc_ag$yr[1],
                       total_ha = round(sc_ag$ha[1]),
                       window_start = min(win), window_end = max(win))
  utils::write.csv(choice, out, row.names = FALSE)
})
