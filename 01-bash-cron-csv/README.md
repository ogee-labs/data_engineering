# Bash Cron CSV Data Fetchers

This repository contains Bash scripts that download public datasets, validate the responses, and save the results or row counts for later use. It is a small example of using `curl`, shell utilities, and `cron` for recurring data-engineering tasks.

## Project structure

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

The CSV and log files are generated at runtime and excluded by `.gitignore`.

## Scripts

### `fetch_fx_history.sh`

Downloads recent foreign-exchange CSV data from the Frankfurter API for USD, GBP, and NGN. The script:

- creates a temporary download file;
- removes the API response header;
- prefixes each data row with the current date;
- appends the rows to `fx_history.csv`;
- appends the total CSV row count and date to `fx_row_counts.log`.

Example appended FX record format:

```text
2026-12-19,2026-12-20,EUR,GBP,0.83696
```

The first date is added by the script; the remaining fields come from the API response.

### `fetch_owid_count.sh`

Downloads Our World in Data's CO2 CSV and counts its lines using `wc -l`. It appends `date,row_count` entries to `row_count.log`.

## Requirements

- Bash
- `curl`
- `awk`
- `wc`
- `tail`
- `cron` if scheduling runs

On Windows, use WSL or another Linux environment.

## Setup

Clone the repository and enter its directory:

```bash
cd 01-bash-cron-csv
chmod +x fetch_fx_history.sh fetch_owid_count.sh
```

The scripts use relative output paths and should be run from the repository directory. To run them from elsewhere, change to the repository directory before executing them.

## Usage

Run the FX fetcher:

```bash
cd /path/to/01-bash-cron-csv
./fetch_fx_history.sh
```

Run the OWID row-count fetcher:

```bash
cd /path/to/01-bash-cron-csv
./fetch_owid_count.sh
```

The scripts use `set -euo pipefail`, exit with an error if the downloaded content is unexpectedly empty or too short, and print a warning to standard error.

## Schedule with cron

Open the current user's crontab:

```bash
crontab -e
```

Schedule the scripts to run daily from the repository directory (replace `/path/to/01-bash-cron-csv` with the actual path):

```cron
0 6 * * * cd /path/to/01-bash-cron-csv && ./fetch_fx_history.sh >> fx_fetch.log 2>&1
15 6 * * * cd /path/to/01-bash-cron-csv && ./fetch_owid_count.sh >> owid_fetch.log 2>&1
```

These examples run at 06:00 and 06:15 every day. Make sure cron is running and has access to the network and the repository path. On Debian/Ubuntu systems, cron can be started with:

```bash
sudo service cron start
```

List scheduled jobs with:

```bash
crontab -l
```

## Generated files

The repository's `.gitignore` excludes downloaded CSV files, logs, and temporary output. Typical generated files include:

- `fx_history.csv` — appended FX data;
- `fx_row_counts.log` — date and FX CSV row-count entries;
- `row_count.log` — date and OWID row-count entries;
- cron redirection logs, such as `fx_fetch.log` and `owid_fetch.log`.

## Notes

- Public API availability and response formats can change.
- `wc -l` counts newline characters, so a file's final row may not be counted when it does not end with a newline.
- Cron executes with a limited environment. Use absolute paths in cron entries and ensure `curl`, `awk`, `wc`, and `tail` are available on `PATH`, or specify their absolute paths.
