-- Phishing URL Detector — Деректер базасының схемасы (13 және 14 аптаға сай)

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(20) DEFAULT 'user', -- user немесе admin
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS url_checks (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    original_url TEXT NOT NULL,
    source_type VARCHAR(50) DEFAULT 'Web URL',
    risk_score DECIMAL(5,2),
    status VARCHAR(20) DEFAULT 'pending', -- approved (қауіпсіз), rejected (фишинг), pending (тексерілуде)
    checked_at DATE DEFAULT (CURRENT_DATE),
    notes VARCHAR(255),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- 13-апта мен 14-апта экрандарына (05-ші тізім) арналған нақты INSERT деректері
INSERT INTO users (id, full_name, email, password_hash, role) VALUES 
(1, 'Асылым Құралбай', 'asylym@aues.kz', 'hashed_pass_123', 'admin');

INSERT INTO url_checks (id, user_id, original_url, source_type, risk_score, status, checked_at, notes) VALUES
(1, 1, 'https://egov.kz/cms/ru', 'Web URL', 2.10, 'approved', '2026-11-20', 'Ресми мемлекеттік сайт'),
(2, 1, 'http://kaspi-kz-bonus-verify.xyz/login', 'SMS', 96.80, 'rejected', '2026-11-21', 'Жалған банк бонустары'),
(3, 1, 'https://aues.edu.kz/student-portal', 'Web URL', 1.40, 'approved', '2026-11-22', 'Университет порталы'),
(4, 1, 'http://halyk-bank-secure-update.net', 'Email', 89.50, 'rejected', '2026-11-23', 'Фишингтік сілтеме'),
(5, 1, 'https://promo-delivery-kz24.top/track', 'Web URL', 54.00, 'pending', '2026-11-24', 'Шүбәлі жеткізу сервисі');
