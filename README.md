[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24784382.svg)](https://doi.org/10.5281/zenodo.24784382)

# <Enhancer-aging>

**Source code for the work "Age-associated enhancer dynamics and their impact on cardiac gene regulation"**
🔗 [https://www.biorxiv.org/content/10.64898/2026.12.10.772221v1](https://doi.org/10.64898/2026.12.10.772221) 

---

## Overview

This repository contains the code and workflow used for the analyses in the study. The analysis is written in **R** and provided as an **R Markdown** document for reproducibility.

---

## Repository structure

| Element            | Description                                                                                   |
| ------------------ | --------------------------------------------------------------------------------------------- |
| `./Helper_scripts` | Utility scripts (e.g. `packages_check.R`, `merge_bigwig_tracks.sh` etc.). |
| `Script.Rmd`       | R Markdown source used to perform the analyses and generate the figures.                     |
| `Script.html`      | Knitted HTML output of `Script.Rmd`, for viewing in a web browser.                            |
| `./data`           | **Not included in this repository** – download from Zenodo (see below).                       |

---

## Reproducing the analysis

`Script.Rmd` expects its input data in a `./data/` directory at the repository root.

```bash
# download and unpack the data from Zenodo (~1 GB)
wget https://zenodo.org/records/24784382/files/data.tar.gz
tar -xzvf data.tar.gz          # creates ./data/
```

Then, in R:

```r
source("Helper_scripts/packages_check.R")   # install/check dependencies
rmarkdown::render("Script.Rmd")
```

Tested with R v4.4.0 (see `sessionInfo()` at the end of `Script.html`).

---

## Notes

* The processed data (`./data`, ~1 GB) is archived on Zenodo: https://doi.org/10.5281/zenodo.24784382

## Citation

If you use this code or data, please cite: [https://www.biorxiv.org/content/10.64898/2026.12.10.772221v1](https://doi.org/10.64898/2026.12.10.772221) 

## License

Code: MIT (see `LICENSE`). Data on Zenodo: CC BY 4.0.
