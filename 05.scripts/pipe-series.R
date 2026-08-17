# GENERATED FILE. Do not edit.
# Written from 01.manuscript/manuscript.qmd by the pipe-purl chunk.
# Edit the chunk in the manuscript and regenerate; edits here are lost.
# Run from the repository root.

# Build the two annual series per region. Each year's polygons are rasterised
# onto a 500 m grid so overlapping sketch polygons dissolve; damage extent is
# occupied area per region, newly affected area is occupied area absent from
# the union of the preceding three years, and results are written
# incrementally so an interruption costs one year, not the run.
local({
  root <- if (file.exists("01.manuscript")) normalizePath(".") else normalizePath("..")
  inputs <- file.path(root, "02.inputs")
  derived <- file.path(inputs, "derived")
  out <- file.path(derived, "regional-series.csv")
  if (file.exists(out)) return(invisible(NULL))
  ch <- utils::read.csv(file.path(derived, "agent-choice.csv"),
                        stringsAsFactors = FALSE)
  reg <- sf::st_transform(sf::st_read(file.path(derived, "bc-nr-regions.geojson"),
                                      quiet = TRUE), 3005)
  reg$name <- gsub(" Natural Resource Region", "", reg$REGION_NAME)
  grid <- terra::rast(terra::ext(terra::vect(reg)), resolution = 500,
                      crs = "EPSG:3005")
  reg_id <- terra::values(terra::rasterize(terra::vect(reg), grid,
                                           field = seq_len(nrow(reg))))[, 1]
  gpkg <- file.path(derived, "agent-polys.gpkg")
  lay <- sf::st_layers(gpkg)$name[1]
  yrs <- ch$window_start[1]:ch$window_end[1]
  prev <- list(integer(0), integer(0), integer(0))
  rows <- list()
  for (y in yrs) {
    v <- try(terra::vect(gpkg, query = sprintf(
      "SELECT * FROM %s WHERE CAPTURE_YEAR = %d", lay, y)), silent = TRUE)
    cells <- integer(0)
    if (!inherits(v, "try-error") && nrow(v) > 0) {
      r <- terra::rasterize(v, grid, field = 1, background = NA)
      cells <- which(!is.na(terra::values(r)[, 1]))
    }
    new_cells <- setdiff(cells, unique(unlist(prev)))
    ext_by <- table(factor(reg_id[cells], levels = seq_len(nrow(reg))))
    new_by <- table(factor(reg_id[new_cells], levels = seq_len(nrow(reg))))
    rows[[length(rows) + 1]] <- data.frame(
      region = reg$name, year = y,
      extent_km2 = as.numeric(ext_by) * 0.25,
      new_km2 = as.numeric(new_by) * 0.25)
    prev <- c(prev[-1], list(cells))
    utils::write.csv(do.call(rbind, rows), out, row.names = FALSE)
  }
})
