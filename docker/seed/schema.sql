-- Creates the default empty tables. MariaDB runs this on first boot, before
-- seed.sql (files run in alphabetical order). Keep in sync with database/sql_db.py.

CREATE TABLE IF NOT EXISTS users (
    id          BIGINT UNSIGNED PRIMARY KEY,
    name        VARCHAR(32),
    description VARCHAR(128),
    balance     INTEGER NOT NULL,
    last_reward DATETIME
);

CREATE TABLE IF NOT EXISTS game_stats (
    id          INTEGER UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    user_id     BIGINT UNSIGNED NOT NULL,
    name        VARCHAR(128) NOT NULL,
    date        DATETIME NOT NULL,
    bet         INTEGER NOT NULL,
    payout      INTEGER NOT NULL,
    is_win      BOOLEAN NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE
);
