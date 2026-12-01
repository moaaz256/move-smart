# Data Directory

Place local GTFS source files in this directory when working with the project.

Examples include `agency.txt`, `stops.txt`, `routes.txt`, `trips.txt`, and `stop_times.txt`.

## Guidelines

- Do not commit raw data files unless the project explicitly requires it and redistribution is permitted.
- The repository-level `.gitignore` excludes common `.csv` and `.zip` files; check the status of other source file extensions before committing.
- Keep a note of the feed source, download date, and feed version.
- Upload the required files to the Snowflake stage for ingestion.

This directory contains instructions only; source data is not stored in Git by default.
