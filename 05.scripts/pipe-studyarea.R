# GENERATED FILE. Do not edit.
# Written from 01.manuscript/manuscript.qmd by the pipe-purl chunk.
# Edit the chunk in the manuscript and regenerate; edits here are lost.
# Run from the repository root.

# Build the temperature control surface: CHELSA V2.1 bio1 (annual mean
# temperature, 1981 to 2010 climatology, 30 arc-seconds), read as a
# cloud-optimised GeoTIFF over HTTP so only the British Columbia window is
# transferred, then projected to 1 km BC Albers and masked to the regions.
# WorldClim 2.1 at 10 arc-minutes is the recorded alternative; its server was
# unreachable on the retrieval date, 2026-08-16.
local({
  root <- if (file.exists("01.manuscript")) normalizePath(".") else normalizePath("..")
  derived <- file.path(root, "02.inputs", "derived")
  out <- file.path(derived, "bc-temperature.tif")
  if (file.exists(out)) return(invisible(NULL))
  reg <- sf::st_read(file.path(derived, "bc-nr-regions.geojson"), quiet = TRUE)
  u <- paste0("/vsicurl/https://os.zhdk.cloud.switch.ch/chelsav2/GLOBAL/",
              "climatologies/1981-2010/bio/CHELSA_bio1_1981-2010_V.2.1.tif")
  bio1 <- terra::rast(u)
  reg_ll <- sf::st_transform(reg, 4326)
  tmp <- terra::crop(bio1, terra::ext(terra::vect(reg_ll)) + 0.5)
  # CHELSA distributes bio1 as scaled Kelvin. terra applies the file's scale
  # and offset tags when present; if the cropped values are still far outside
  # a plausible Celsius range for BC, apply the documented transform.
  mm <- unname(terra::minmax(tmp))
  if (min(mm) > 150) tmp <- tmp * 0.1 - 273.15
  tmp <- terra::project(tmp, "EPSG:3005", res = 1000)
  tmp <- terra::mask(tmp, terra::vect(sf::st_transform(reg, 3005)))
  names(tmp) <- "tmean"
  terra::writeRaster(tmp, out, overwrite = TRUE,
                     wopt = list(gdal = "COMPRESS=DEFLATE"))
})
