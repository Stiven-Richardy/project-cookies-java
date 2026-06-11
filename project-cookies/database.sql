CREATE TABLE IF NOT EXISTS exchange_rate (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    currency_code TEXT NOT NULL UNIQUE,
    rate REAL NOT NULL
);

INSERT INTO exchange_rate (currency_code, rate) VALUES ('USD', 5.15);
INSERT INTO exchange_rate (currency_code, rate) VALUES ('EUR', 5.55);
INSERT INTO exchange_rate (currency_code, rate) VALUES ('GBP', 6.45);
INSERT INTO exchange_rate (currency_code, rate) VALUES ('JPY', 0.033);