# Quarter-adjusted comparison on public rows, with an assumed 1% a year effort creep;
# synthetic fixtures retain year only.
calculate <- function(context) {
  cpue(context$parents$extract$sets, vessel_effect = FALSE, stratum_effect = FALSE,
       effort_creep = 0.01)
}
