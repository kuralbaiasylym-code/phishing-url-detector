# Фишингтік URL-сілтемелерді анықтау жүйесі (Phishing URL Detector)

Машиналық оқыту алгоритмдерін қолдана отырып, веб-сілтемелер мен электрондық хаттардағы фишингтік шабуылдарды автоматты түрде анықтайтын және талдайтын веб-қосымша.

## Пайдаланушылар
- Пайдаланушы (User)
- Жүйе әкімшісі (Admin)

## Негізгі Талаптар (Т1–Т8)
1. Пайдаланушы жүйеге кіреді (Login).
2. Пайдаланушы күмәнді `url_text` енгізіп, тексеруге жібереді.
3. Жүйе сілтемені өңдеп, ML модель арқылы талдайды.
4. Нәтижесінде `verdict` (legitimate / phishing) және `probability` анықталады.
5. Қате енгізілген жағдайда қате хабарламасы көрсетіледі.
6. Пайдаланушы өз тексерулерінің тізімін көреді (`paypa1-secure-login.xyz` сияқты INSERT мысалдары).
7. Әкімші профиль және аналитикалық есептерді басқарады.
8. Барлық экрандар арасында кері қайту (назад) және басты бетке өту стрелкалары жұмыс істейді.

## Құжаттама (12–13 апта)
- [Activity диаграммасы: URL тексеру](docs/analysis/activity-check-url.png)
- [Sequence диаграммасы: URL тексеру](docs/analysis/sequence-check-url.png)
- [Контекстік DFD диаграммасы](docs/analysis/dfd-context.png)
- [0-деңгей DFD диаграммасы](docs/analysis/dfd-level0.png)
- [1-деңгей DFD диаграммасы](docs/analysis/dfd-level1.png)
- [ERD диаграммасы](docs/database/erd.png)
- [База схемасы және INSERT](docs/database/schema.sql)
- [SQL сұраныстары](docs/database/queries.sql)

## Навигация және экран макеттері (14 апта)

- [Навигация диаграммасы (сһығу стрелкаларымен)](docs/ui/navigation.png) ([drawio](docs/ui/navigation.drawio))
- [01. Кіру экраны](docs/ui/screens/01-login.png) ([drawio](docs/ui/screens/01-login.drawio))
- [02. Басты бет](docs/ui/screens/02-home.png) ([drawio](docs/ui/screens/02-home.drawio))
- [03. URL тексеру формасы](docs/ui/screens/03-request-form.png) ([drawio](docs/ui/screens/03-request-form.drawio))
- [04. Қате экраны](docs/ui/screens/04-error-state.png) ([drawio](docs/ui/screens/04-error-state.png))
- [05. Тексерулер тізімі (назад стрелкасы бар)](docs/ui/screens/05-requests-list.png) ([drawio](docs/ui/screens/05-requests-list.drawio))
- [06. Профиль және аналитика (назад стрелкасы бар)](docs/ui/screens/06-analytics-profile.png) ([drawio](docs/ui/screens/06-analytics-profile.drawio))
- [Интерфейсті бағалау есебі](docs/ui/evaluation.md)

### Сәйкестік кестесі (Деректер базасы мен макеттер)

| Экран атауы | README талабы | База кестелері (`schema.sql`) | Қолданылатын нақты бағандар |
| :--- | :--- | :--- | :--- |
| **01. Кіру экраны** | Т1 | `users` | `email`, `password_hash` |
| **02. Басты бет** | Т2 | `urls`, `scans` | `url_text`, `scanned_at` |
| **03. URL тексеру формасы** | Т2, Т3 | `urls`, `scans` | `url_text`, `verdict`, `probability` |
| **04. Қате экраны** | Т5 | `urls` | Валидация қатесі (`url_text` форматы) |
| **05. Тексерулер тізімі** | Т4, Т6 | `urls`, `scans`, `ml_models` | `url_text` (paypa1-secure-login.xyz), `verdict`, `probability` |
| **06. Профиль және аналитика**| Т7 | `users`, `scans` | Статистика және есептер |

### Түстер кестесі (`verdict` бойынша)

| Нәтиже (`verdict`) | Түс атауы | HEX коды | Қолданылуы |
| :--- | :--- | :--- | :--- |
| **legitimate** | Жасыл | `#28a745` | Қауіпсіз (сенімді) сілтемелер мен индикаторлар |
| **phishing** | Қызыл | `#dc3545` | Қауіпті (фишингтік) сілтемелер мен қателер |
| **Негізгі әрекет** | Көк | `#007bff` | Батырмалар және экран тақырыптары |
| **Фон / Мәтән** | Ақ / Сұр | `#f8f9fa` / `#212529` | Жұмыс аймағының фоны мен негізгі мәтін |
