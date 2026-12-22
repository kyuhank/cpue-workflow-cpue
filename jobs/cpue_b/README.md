# CPUE analysis B (`cpue_b`)

Estimate the alternative annual CPUE index with a year-and-quarter quasipoisson GLM and an assumed effort creep of 1% a year.

**Path:** Catch and effort rows → effective effort (1% a year creep) → year-and-quarter GLM → annual CPUE index B.

**Inputs:** The aggregate `sets` rows in `runs/extract/output.json`.

**From:** [Extract data (`extract`)](../extract/README.md).

**Settings:** Effort creep from the workflow setting `effort_creep_b` (0.01 per year by default; `{"effort_creep": 0.01}`).

Effort creep stands for the gradual rise in fishing power per hook: reported hooks in year y are multiplied by 1.01^(y − first year) before fitting, so B falls about 1% a year faster than an index without creep. Use the same log(hooks / 1000) offset (on effective hooks), prediction support and first-year normalisation as A, with quarter effects instead of cell–quarter effects. Quarter effects partly confound spatial differences on this support. Saved output includes nominal fish per 1,000 reported hooks and standardised fish per 1,000 effective hooks. Synthetic fixtures retain the year-only Poisson example.

Supply this job's saved upstream results in a context JSON, then run from the repository root:

```sh
make run JOB=cpue_b CONTEXT=/absolute/context.json OUT=/absolute/result
```

[run.R](run.R) defines `calculate(context)`; the component adapter loads its local R
library and writes `response.json` with `result` and `effects`. See the
[job guide](../README.md) for context fields, runtime selection and saved-result rendering.

[Saved report](https://kyuhank.github.io/cpue-workflow-demo/example/cpue_b/report.html) · [Run record](https://kyuhank.github.io/cpue-workflow-demo/example/cpue_b/record.json)
