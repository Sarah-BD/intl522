# make-cartogram.R — build the population and output cartograms for Day 01
#
# Run this ONCE, locally, before rendering the deck. It writes two files:
#   slides/img/cartogram-population.png
#   slides/img/cartogram-gdp.png
# each sized for a full-bleed slide of its own.
#
# Why two files rather than one pair. On a 16:9 slide, a single world map at
# full width is roughly 1400 x 700. Two maps side by side are about half that
# each, and stacking them is worse still, because a near-square canvas becomes
# height-bound. The comparison is made by advancing one slide, not by shrinking
# both maps until they fit together.
#
# Why contiguous rather than Dorling. The Dorling version (circles pushed
# apart) was unreadable at slide scale — no country was recognisable and most
# of the frame was empty. A contiguous cartogram distorts each country's actual
# shape, which keeps the world legible while the areas carry the data. It is
# the classic Worldmapper look. It is also slower: expect a couple of minutes.
#
# install.packages(c("sf", "rnaturalearth", "rnaturalearthdata", "cartogram",
#                    "ggplot2", "dplyr"))
#
# Run from the slides/ directory:
#   setwd(".../Fall 2026 Course Site/slides"); source("data/make-cartogram.R")

library(sf)
library(rnaturalearth)
library(cartogram)
library(ggplot2)
library(dplyr)

dir.create("img", showWarnings = FALSE)

iu_crimson <- "#990000"
iu_gray    <- "#535054"

# Natural Earth ships pop_est and gdp_md (GDP in millions USD) as attributes,
# so nothing needs downloading beyond the package itself.
world <- ne_countries(scale = "medium", returnclass = "sf") %>%
  filter(!is.na(pop_est), !is.na(gdp_md), pop_est > 0, gdp_md > 0,
         admin != "Antarctica") %>%
  st_transform(crs = "+proj=robin") %>%
  st_make_valid()          # cartogram_cont fails on invalid geometries

# Label the ten largest on each measure, placed inside the distorted shape.
label_layer <- function(shp, weight, n = 10) {
  top <- shp %>% slice_max(.data[[weight]], n = n)
  pts <- suppressWarnings(st_point_on_surface(top))
  geom_sf_text(data = pts, aes(label = admin),
               size = 4.6, colour = "white", fontface = "bold")
}

draw <- function(shp, weight, title, subtitle, fill, outfile) {
  p <- ggplot(shp) +
    geom_sf(fill = fill, colour = "white", linewidth = 0.18) +
    label_layer(shp, weight) +
    labs(title = title, subtitle = subtitle,
         caption = "Contiguous cartogram. Country attributes from Natural Earth.") +
    theme_void(base_size = 20) +
    theme(
      plot.title    = element_text(colour = iu_crimson, face = "bold",
                                   size = rel(1.15), hjust = 0.5,
                                   margin = margin(t = 2, b = 2)),
      plot.subtitle = element_text(colour = iu_gray, size = rel(0.8),
                                   hjust = 0.5, margin = margin(b = 4)),
      plot.caption  = element_text(colour = "#7E7E7E", size = rel(0.55), hjust = 0),
      plot.margin   = margin(2, 4, 2, 4)
    )
  ggsave(outfile, p, width = 14, height = 7.2, dpi = 200, bg = "white")
  message("Wrote ", outfile)
}

# ---------------------------------------------------------------------------
# Contiguous cartograms. itermax is the accuracy/speed dial — 8 is usually
# enough to read clearly. Raise it if shapes still look under-distorted.
# If cartogram_cont fails or takes too long, the fallback is
# cartogram_ncont(), which scales each country in place without distorting
# its neighbours: faster, still recognisable, slightly less striking.
# ---------------------------------------------------------------------------
message("Building the population cartogram — this takes a couple of minutes...")
carto_pop <- cartogram_cont(world, weight = "pop_est", itermax = 8)

message("Building the output cartogram...")
carto_gdp <- cartogram_cont(world, weight = "gdp_md", itermax = 8)

draw(carto_pop, "pop_est", "Where the people are",
     "each country's area proportional to its population",
     iu_crimson, "img/cartogram-population.png")

draw(carto_gdp, "gdp_md", "Where the output is",
     "each country's area proportional to its GDP",
     iu_gray, "img/cartogram-gdp.png")

message("Done. Both maps are sized for a full-bleed slide.")
