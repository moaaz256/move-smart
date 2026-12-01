# Analysis

Use this directory for exploratory analysis notebooks or scripts that help understand the GTFS feed and validate analytical assumptions.

Suggested workflow:

1. Profile the source data.
2. Inspect distributions, missing values, and identifier relationships.
3. Explore potential transit questions.
4. Confirm that required fields exist before designing Gold models.
5. Move repeatable warehouse transformations into version-controlled SQL scripts.

Avoid committing large raw data extracts or credentials.
