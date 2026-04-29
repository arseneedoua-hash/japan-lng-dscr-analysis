--L4 M2 Part 1: Schema table brute JOGMEC LNG CIF 2000-2023
-- Source CSV: https://github.com/arseneedoua-hash/japan-lng-dscr-analysis
-- Objectif: Importer "26,179" en TEXT puis nettoyer Part 2

CREATE TABLE lng_japan_raw (
  row_id INTEGER PRIMARY KEY AUTOINCREMENT,
  year_col TEXT,          -- y-ear from CSV      
  month_col TEXT,         -- month from CSV
  price_jpy_ton_raw TEXT  -- price with comma:"26,179"
  );

-- Next: Part 2 = CAST(REPLACE(price_jpy_ton_raw, ',' , '') AS INTEGER)
