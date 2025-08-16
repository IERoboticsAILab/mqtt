CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

CREATE TABLE IF NOT EXISTS device (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name TEXT NOT NULL,
  area TEXT NOT NULL,
  floor TEXT NOT NULL,
  kind TEXT NOT NULL,
  online BOOLEAN NOT NULL DEFAULT FALSE,
  meta JSONB NOT NULL DEFAULT '{}'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS capability (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name TEXT NOT NULL UNIQUE,
  schema JSONB NOT NULL DEFAULT '{}'::jsonb
);

CREATE TABLE IF NOT EXISTS device_capability (
  device_id UUID REFERENCES device(id) ON DELETE CASCADE,
  capability_id UUID REFERENCES capability(id) ON DELETE CASCADE,
  PRIMARY KEY (device_id, capability_id)
);

CREATE TABLE IF NOT EXISTS routing_rule (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  capability_name TEXT NOT NULL,
  selector JSONB NOT NULL DEFAULT '{}'::jsonb,
  strategy TEXT NOT NULL DEFAULT 'any',
  priority INT NOT NULL DEFAULT 100
);

CREATE TABLE IF NOT EXISTS topic_binding (
  device_id UUID REFERENCES device(id) ON DELETE CASCADE,
  state_topic TEXT NOT NULL,
  command_topic TEXT NOT NULL,
  PRIMARY KEY (device_id)
);

CREATE TABLE IF NOT EXISTS device_state (
  device_id UUID REFERENCES device(id) ON DELETE CASCADE,
  last_seen TIMESTAMPTZ,
  state JSONB NOT NULL DEFAULT '{}'::jsonb,
  PRIMARY KEY (device_id)
);
