CREATE TABLE IF NOT EXISTS entries (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    message    TEXT         NOT NULL,
    created_at DATETIME     DEFAULT NOW()
);

INSERT INTO entries (name, message) VALUES
    ('Иван',  'Страхотно приложение!'),
    ('Мария', 'Много хубаво, браво!');
