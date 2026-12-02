-- Деректер базасының схемасы (Макеттер мен талаптарға сай)

CREATE TABLE IF NOT EXISTS url_checks (
    id INT AUTO_INCREMENT PRIMARY KEY,
    iin VARCHAR(12) NOT NULL,
    url_text VARCHAR(255) NOT NULL,
    source_type VARCHAR(50),
    check_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

CREATE TABLE IF NOT EXISTS detection_results (
    id INT AUTO_INCREMENT PRIMARY KEY,
    check_id INT,
    risk_score DECIMAL(5,2),
    verdict VARCHAR(50), -- phishing немесе legitimate
    FOREIGN KEY (check_id) REFERENCES url_checks(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS blacklist (
    id INT AUTO_INCREMENT PRIMARY KEY,
    url VARCHAR(255) NOT NULL,
    risk_score DECIMAL(5,2),
    added_date DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Нақты мысалдар (INSERT) - фишингтік сілтемелер
INSERT INTO url_checks (iin, url_text, source_type, check_date, notes) 
VALUES ('190540012345', 'paypa1-secure-login.xyz', 'Browser Extension', NOW(), 'Шүбәлі төлем сілтемесі анықталды');

INSERT INTO detection_results (check_id, risk_score, verdict) 
VALUES (1, 95.50, 'phishing');

INSERT INTO blacklist (url, risk_score) 
VALUES ('paypa1-secure-login.xyz', 98.00);