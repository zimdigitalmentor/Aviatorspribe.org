-- A browser key can be used by different accounts on the same device.
-- Keep each account limited to one active device and each (device, account)
-- binding limited to one active row. Revoked bindings remain as history.
ALTER TABLE devices DROP CONSTRAINT devices_pkey;
ALTER TABLE devices ALTER COLUMN id SET NOT NULL;

CREATE UNIQUE INDEX devices_active_device_user
  ON devices (id, user_id)
  WHERE revoked_at IS NULL;

CREATE INDEX IF NOT EXISTS devices_id_idx ON devices (id);
