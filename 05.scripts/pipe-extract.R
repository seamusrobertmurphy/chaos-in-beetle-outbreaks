# GENERATED FILE. Do not edit.
# Written from 01.manuscript/manuscript.qmd by the pipe-purl chunk.
# Edit the chunk in the manuscript and regenerate; edits here are lost.
# Run from the repository root.

# Extract the selected agent's polygons, all severities, all years, from the
# File Geodatabase into a GeoPackage, streamed by GDAL so the archive is
# never read into memory.
local({
  root <- if (file.exists("01.manuscript")) normalizePath(".") else normalizePath("..")
  inputs <- file.path(root, "02.inputs")
  derived <- file.path(inputs, "derived")
  out <- file.path(derived, "agent-polys.gpkg")
  if (file.exists(out)) return(invisible(NULL))
  ch <- utils::read.csv(file.path(derived, "agent-choice.csv"),
                        stringsAsFactors = FALSE)
  gdb <- file.path(inputs, "survey", "pest_infestation_poly.gdb")
  ogr <- Sys.which("ogr2ogr")
  if (ogr == "") ogr <- "/opt/local/bin/ogr2ogr"
  system2(ogr, c("-f", "GPKG", out, gdb, "-nlt", "MULTIPOLYGON",
                 "-select", "PEST_SEVERITY_CODE,CAPTURE_YEAR,AREA_HA",
                 "-where", paste0("\"PEST_SPECIES_CODE='", ch$code[1], "'\""),
                 "pest_infestation_poly"))
})
