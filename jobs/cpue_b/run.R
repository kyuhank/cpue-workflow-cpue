# Quarter-adjusted comparison on public rows, with an assumed effort creep (workflow
# setting effort_creep_b, 1% a year by default); synthetic fixtures retain year only.
calculate <- function(context) {
  cpue(context$parents$extract$sets, vessel_effect = FALSE, stratum_effect = FALSE,
       effort_creep = context$settings$effort_creep_b)
}
