# Project Overview

## What is Move Smart?

Move Smart is a data engineering project focused on building a data warehouse from public transportation data provided in the **GTFS (General Transit Feed Specification)** format.

GTFS commonly represents transit networks through related text files. Depending on the feed, these files can describe agencies, routes, stops, trips, service calendars, stop times, shapes, and other operational details.

## Problem and motivation

Transit feeds are distributed as multiple related files. Before they can support consistent analysis, the data needs to be loaded, typed, cleaned, validated, and organized into useful analytical structures.

Move Smart demonstrates this end-to-end warehouse workflow using Snowflake.

## Objectives

1. Load the source GTFS files into Snowflake.
2. Retain the raw source representation in the Bronze layer.
3. Apply data cleaning and standardization in Silver.
4. Build analytical models in Gold based on defined questions.
5. Add data quality checks and technical documentation.

## Scope

The initial scope is the data warehouse and its SQL-based processing workflow. Dashboards, applications, and specific analytical outputs should be documented only when they are actually implemented.

## Technology

- Snowflake
- SQL
- GTFS source files
- Medallion Architecture

## Current status

The repository is being organized while the Snowflake implementation is developed. Update this section as ingestion, transformations, and analytical models are completed.
