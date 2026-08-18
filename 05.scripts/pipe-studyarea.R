# GENERATED FILE. Do not edit.
# Written from 01.manuscript/manuscript.qmd by the pipe-purl chunk.
# Edit the chunk in the manuscript and regenerate; edits here are lost.
# Run from the repository root.

# Build the temperature control surface: WorldClim 2.1 bio1 (annual mean
# temperature, 1970 to 2000 climatology, 2.5 arc-minutes), downloaded once,
# cropped to British Columbia, projected to 1 km BC Albers and masked to the
# regions.
#
# Swapped from CHELSA V2.1 on 2026-08-18. CHELSA was used at execution because
# the WorldClim server was unreachable on 2026-08-16, but CHELSA's licence page
# is script-rendered and could not be read, so its terms stood recorded as
# unread and unusable for submission. WorldClim's licence was read from
# worldclim.org/about.html on 2026-08-18 and states: "The data are freely
# available for academic use and other non-commercial use... Using the data to
# create maps for publishing of academic research articles is allowed."
#
# Two differences are consequential and are reported rather than absorbed. The
# resolution is coarser, 2.5 arc-minutes against 30 arc-seconds, which is
# immaterial for a regional mean over areas of 96,800 to 263,300 square
# kilometres but is a change. The climatology window differs, 1970 to 2000
# against 1981 to 2010, so the two surfaces are not the same quantity; the
# superseded CHELSA raster is retained beside this one for comparison.
local({
  root <- if (file.exists("01.manuscript")) normalizePath(".") else normalizePath("..")
  derived <- file.path(root, "02.inputs", "derived")
  out <- file.path(derived, "bc-temperature.tif")
  if (file.exists(out)) return(invisible(NULL))
  reg <- sf::st_read(file.path(derived, "bc-nr-regions.geojson"), quiet = TRUE)
  # WorldClim ships one zip per resolution holding all 19 bioclimatic
  # variables; only bio1 is extracted. The archive is kept outside the
  # repository and is gitignored.
  zipf <- file.path(derived, "wc2.1_2.5m_bio.zip")
  if (!file.exists(zipf)) {
    # R's default download timeout is 60 s, which a 628 MB archive cannot meet.
    old_to <- getOption("timeout"); on.exit(options(timeout = old_to), add = TRUE)
    options(timeout = 3600)
    utils::download.file(
      "https://geodata.ucdavis.edu/climate/worldclim/2_1/base/wc2.1_2.5m_bio.zip",
      zipf, mode = "wb", quiet = TRUE)
  }
  tif <- "wc2.1_2.5m_bio_1.tif"
  if (!file.exists(file.path(derived, tif)))
    utils::unzip(zipf, files = tif, exdir = derived)
  bio1 <- terra::rast(file.path(derived, tif))
  reg_ll <- sf::st_transform(reg, 4326)
  tmp <- terra::crop(bio1, terra::ext(terra::vect(reg_ll)) + 0.5)
  # WorldClim bio1 is degrees Celsius already, unlike CHELSA's scaled Kelvin.
  # The guard stays so a wrong product cannot pass silently.
  mm <- unname(terra::minmax(tmp))
  if (min(mm) > 150) tmp <- tmp * 0.1 - 273.15
  tmp <- terra::project(tmp, "EPSG:3005", res = 1000)
  tmp <- terra::mask(tmp, terra::vect(sf::st_transform(reg, 3005)))
  names(tmp) <- "tmean"
  terra::writeRaster(tmp, out, overwrite = TRUE,
                     wopt = list(gdal = "COMPRESS=DEFLATE"))
})
