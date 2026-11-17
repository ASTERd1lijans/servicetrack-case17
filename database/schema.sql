-- Проектируемая схема PostgreSQL для MVP «СервисТрек».
-- Служит архитектурным артефактом; до запуска приложения необходимо реализовать
-- серверную проверку порядка стадий и запрета перекрывающихся интервалов.
CREATE TABLE IF NOT EXISTS devices (
  id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  sn VARCHAR(100) NOT NULL UNIQUE,
  model TEXT NOT NULL,
  warranty_until DATE NOT NULL
);

CREATE TABLE IF NOT EXISTS tickets (
  id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  device_id BIGINT NOT NULL REFERENCES devices(id),
  client_code VARCHAR(100) NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  warranty_flag BOOLEAN NOT NULL,
  current_stage VARCHAR(16) NOT NULL DEFAULT 'intake',
  CONSTRAINT valid_ticket_stage CHECK (current_stage IN
    ('intake','diagnose','repair','ready','issued'))
);

CREATE TABLE IF NOT EXISTS stages (
  id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  ticket_id BIGINT NOT NULL REFERENCES tickets(id) ON DELETE CASCADE,
  stage_name VARCHAR(16) NOT NULL,
  start_ts TIMESTAMPTZ NOT NULL,
  end_ts TIMESTAMPTZ NOT NULL,
  CONSTRAINT valid_stage CHECK (stage_name IN
    ('intake','diagnose','repair','ready','issued')),
  CONSTRAINT valid_interval CHECK (start_ts < end_ts),
  CONSTRAINT unique_ticket_stage UNIQUE (ticket_id, stage_name)
);

CREATE TABLE IF NOT EXISTS import_log (
  id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  batch_code VARCHAR(128) NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  accepted_count INTEGER NOT NULL DEFAULT 0 CHECK (accepted_count >= 0),
  rejected_count INTEGER NOT NULL DEFAULT 0 CHECK (rejected_count >= 0),
  errors JSONB NOT NULL DEFAULT '[]'::jsonb
);

CREATE TABLE IF NOT EXISTS sla_snapshots (
  ticket_id BIGINT PRIMARY KEY REFERENCES tickets(id) ON DELETE CASCADE,
  cycle_hours NUMERIC(12, 2),
  breach_sla BOOLEAN,
  calculated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_ticket_created ON tickets(created_at);
CREATE INDEX IF NOT EXISTS idx_stages_ticket ON stages(ticket_id, stage_name);
CREATE INDEX IF NOT EXISTS idx_log_created ON import_log(created_at);
