CREATE TABLE IF NOT EXISTS myh_2025 AS (
    SELECT * FROM read_xlsx('data/myh_2025_raw.xlsx', sheet = 'Tabell 3', range = 'A7:Z', stop_at_empty = true)
);