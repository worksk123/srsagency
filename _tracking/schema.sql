CREATE TABLE IF NOT EXISTS settings (k TEXT PRIMARY KEY, v TEXT);
CREATE TABLE IF NOT EXISTS visitors (vid TEXT PRIMARY KEY, link TEXT UNIQUE, fbc TEXT, fbp TEXT, ip TEXT, ua TEXT, url TEXT, created INTEGER);
CREATE INDEX IF NOT EXISTS visitors_ip ON visitors(ip, created);
CREATE TABLE IF NOT EXISTS requests (chat_id TEXT, user_id TEXT, vid TEXT, event_id TEXT, status TEXT, attempts INTEGER DEFAULT 0, error TEXT, created INTEGER, PRIMARY KEY (chat_id, user_id));
CREATE INDEX IF NOT EXISTS requests_status ON requests(status, created);
