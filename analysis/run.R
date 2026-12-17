# Run from the repository root with Rscript analysis/run.R
setwd("analysis")
lines <- readLines("mbta.Rmd")
starts <- grep("^```[{]r", lines)
ends <- grep("^```$", lines)
stopifnot(length(starts)==length(ends),all(starts<ends))
for (i in seq_along(starts)) {
  code <- lines[(starts[i]+1):(ends[i]-1)]
  eval(parse(text=code), envir=globalenv())
}
