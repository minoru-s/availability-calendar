CREATE TABLE IF NOT EXISTS calendar (
  id INTEGER PRIMARY KEY CHECK (id = 1),
  version INTEGER NOT NULL,
  data TEXT NOT NULL,
  previous TEXT,
  published_at TEXT,
  previous_published_at TEXT,
  legacy_checked_at TEXT
);

CREATE TABLE IF NOT EXISTS private_day_notes (
  day TEXT PRIMARY KEY NOT NULL,
  text TEXT NOT NULL CHECK (length(text) BETWEEN 1 AND 2000),
  version TEXT NOT NULL
);
