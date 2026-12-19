# Data Engineering Practice

A central repository documenting my hands-on journey in data engineering. Each subdirectory contains an independent practice project, task, or mini-pipeline covering ingestion, transformation, automation, and storage.

## Projects

| Project | Stack / Tools | Description | Status |
| :--- | :--- | :--- | :--- |
| [`01-bash-cron-csv`](./01-bash-cron-csv) | Bash, Cron, `curl`, `awk`, CSV | Automated scripts to fetch daily FX rates (Frankfurter API) and OWID CO₂ dataset row counts, append to CSVs, and log runs via cron. | In Progress |
| `02-...` | *TBD* | *Add next project description here.* | Planned |

## Repository Structure

```text
data_engineering/
├── 01-bash-cron-csv/
│   ├── fetch_fx_history.sh    # Downloads and appends FX history
│   ├── fetch_owid_count.sh    # Downloads OWID data and logs its row count
│   ├── fx_history.csv         # Generated FX history
│   ├── fx_row_counts.log      # Generated FX row-count log
│   ├── row_count.log          # Generated OWID row-count log
│   ├── .gitignore             # Excludes generated CSV/log and local files
│   ├── instructions.txt       # Original task instructions
│   └── README.md
└── README.md
```
