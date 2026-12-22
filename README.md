# Traceable CPUE Workflow: CPUE jobs

R code for 8 of the 22 jobs in the
[Traceable CPUE Workflow](https://github.com/kyuhank/cpue-workflow-demo): data
submission, quality check, database, extract, CPUE analyses A and B, their
comparison and the CPUE report. The coordinator runs each job from a fixed
commit of this repository. The two indices feed the
[assessment jobs](https://github.com/kyuhank/cpue-workflow-assessment), whose
fits feed the [MSE jobs](https://github.com/kyuhank/cpue-workflow-mse).

## Method

The data are released WCPFC aggregates for the Fiji longline fleet: one record
per year, 5° cell and quarter, 2000–2022. Vessels are not identified; `set_id`
names an aggregate record, not a fishing set.

Both analyses fit a quasipoisson GLM with a log link and `log(hooks / 1000)` as
an offset.

- A: year and cell–quarter effects.
- B: year and quarter effects, with an assumed effort creep of 1% a year (a hook
  in year y counts as 1.01^(y − first year) hooks of the first year).

Predictions at 1000 hooks are averaged over the six strata with equal weights in
every year and divided by the first-year value. Released zero catches are kept.
An effort filter that removes a whole year or stratum stops the job.

The indices describe the selected fleet and strata, not the whole stock. There
are no confidence intervals and no stock advice.

## Run a job

You need R with `jsonlite`, Make and Docker on the host; the pinned image in
`runtime.json` holds the rest.

```sh
make runtime JOB=cpue_a     # show the image the job uses
make run JOB=cpue_a CONTEXT="$PWD/examples/context.json" OUT=/absolute/new-folder
make test                   # adapter and report checks, no Docker needed
```

`examples/context.json` is a small synthetic input that shows the interface. In
the workflow the coordinator writes the context from saved upstream results. See
the [job guide](jobs/README.md) for the context fields and for rendering a report
from a saved result.

## Layout

| Path | Holds |
| --- | --- |
| `R/cpue.R` | the calculations |
| `R/common.R` | input checks and small helpers |
| `jobs/<job>/` | `run.R`, which defines `calculate(context)`, and a short guide |
| `R/adapter.R`, `R/runtime.R`, `scripts/` | reading the context, choosing the image, running in Docker |
| `R/render.R`, `reports/`, `jobs/cpue_report/report.qmd` | report pages from saved results |
| `tests/` | checks of the adapter and the report code |
| `runtime.json` | the pinned image |
| `SOURCE.json` | where the library code came from, and its checksum |

`R/common.R`, `R/adapter.R`, `R/runtime.R`, `R/render.R`, `scripts/`, `tests/`
and `Makefile` are the same in the three analysis repositories. Change them
together.

The code started in `kyuhank/cpue-workflow-demo` at commit
`b6dc067d5346d3809edf0ad66a0f6c7e7d07ce93`; this version adds the public-data
method and keeps the synthetic year–vessel Poisson example.

MIT licence.
