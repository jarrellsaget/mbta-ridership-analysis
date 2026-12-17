# MBTA data and verification

The original inputs came from the supplied RStudio export. Copy both files from the companion data archive into this directory. The original draft linked the [MBTA Rider Census](https://www.mbta.com/performance-metrics/the-rider-census) for background. The export did not establish original download URLs or redistribution terms.

| Local file | Rows × fields | MD5 of supplied bytes |
|---|---:|---|
| NTD_Reporting.csv | 5,020 × 7 | e580a9ca55154f9412d5470fc5465908 |
| rail.csv | 15,761 × 14 | 192024d39d70594ac77d5c0a02d71424 |

## NTD Reporting

July 2018 through August 2026. Each month_of_service, route_or_line and daytype combination is unique. daycount counts service days, ridership_total and ridership_average are reported ride measures, and ObjectId identifies the row. No missing values were found.

June 2026 is the last common month. Use Total rows alone for monthly totals. June Heavy Rail (10,608,244) plus Light Rail (3,867,084) gives 14,475,328. Summing individual lines gives one ride less. Use All Bus alone to avoid counting bus components twice. For January–June, weight weekday averages by each mode’s reported service days. June 2026 has 21 weekdays for commuter rail and 22 for bus and subway. The published averages are rounded.

## Commuter Rail Ridership by Trip, Season, Route Line, and Stop

Original filename: `MBTA_Commuter_Rail_Ridership_by_Trip%2C_Season%2C_Route_Line%2C_and_Stop..csv`. Only the filename changed.

season covers Spring 2012, Spring 2018 and Fall 2024. route_id, route_name, train and direction_id describe the trip. day_type_id and day_type_name identify weekdays throughout. stop_time, stop_id and stopsequence describe the stop. average_ons, average_offs and average_load measure boardings, alightings and onboard load. ObjectId identifies the row. One stopsequence is missing across the full file. It is unused.

All 5,773 Fall 2024 records have distinct station, route, direction and train keys. The four selected hubs have 842 records and the 13 outer stops have 729. The original row averages therefore survive the uniqueness check, but they cannot measure service intervals. No neighborhood percentages or synthetic map values are included.
