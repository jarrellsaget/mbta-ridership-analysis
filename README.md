# MBTA ridership and service in outer Boston

**Do lower boarding counts make a case for expanding commuter rail?** The four selected hubs averaged 210.5 recorded train stops per station in Fall 2024, compared with 56.1 at 13 selected outer Boston stations. Riders at those stations had fewer recorded opportunities to board. Ridership alone cannot tell us how many additional trips better service would attract.

[Read the R analysis](analysis/mbta.Rmd) · [Compare all 17 stations](reports/stations.csv) · [Review the data](data/SOURCES.md)

## How ridership changed

![January to June average weekday rides by mode from 2019 to 2026](visualizations/weekday.png)

In the first half of 2026, average weekday ridership reached about 89% of its 2019 level on commuter rail, 80% on buses and 70% on the subway. These are systemwide comparisons. They cannot establish how individual neighborhoods recovered.

| Mode | June 2026 rides, all days | Jan–Jun 2026 average weekday rides |
|---|---:|---:|
| Subway | 14,475,328 | 482,293 |
| Bus | 8,779,507 | 310,525 |
| Commuter rail | 2,657,140 | 107,983 |

## Where riders boarded

South Station led the Fall 2024 weekday sample with 22,467 summed average boardings, followed by North Station (11,186), Back Bay (6,786), Ruggles (3,166) and Salem (1,739). These are station events across trips, not unique riders. The hub comparison counts distinct train records, not departures per hour. A timetable and operating records would help test how long riders actually wait.

## Reproduce

Place the two snapshots as described in [data/SOURCES.md](data/SOURCES.md). From the repository root run `Rscript analysis/run.R` with R 4.x. It executes the R Markdown chunks and regenerates [weekday averages](reports/weekday.csv), station results and the chart. For HTML, install knitr and rmarkdown once with `install.packages(c("knitr","rmarkdown"))` and use Knit in RStudio with Pandoc available. Keep the default document working directory.

## Credit and AI disclosure

Adapted from *Public transit expansion outer Boston*, an ECON 305 group project by Jarrell Saget and classmates. Credit for the original analysis belongs to the group. The group used ChatGPT to develop and debug code, improve visualizations, check for analytical errors and resolve file issues. AI also assisted with the portfolio revision, verification and documentation.
