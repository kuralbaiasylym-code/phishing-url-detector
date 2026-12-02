# Фишингтік URL-сілтемелерді анықтау жүйесі (Phishing URL Detector)

Машиналық оқыту алгоритмдерін қолдана отырып, веб-сілтемелер мен электрондық хаттардағы фишингтік шабуылдарды автоматты түрде анықтайтын және талдайтын веб-қосымша.

## Пайдаланушылар
- Пайдаланушы (User)
- Жүйе әкімшісі (Admin)

## Талаптар
1. Пайдаланушы күмәнді URL-сілтемені веб-интерфейске енгізіп, сканерлеуге жібереді.
2. Жүйе сілтеменің синтаксистік және домендік белгілерін талдайды.
3. Модель сілтемені «Қауіпсіз» немесе «Фишингтік» деп жіктейді.
4. Пайдаланушы тексеру нәтижесі мен қауіп деңгейін көреді.
5. Тіркелген пайдаланушы өз тексерулерінің тарихын көре алады.
6. Әкімші базаны басқарып, ML моделін жаңартады.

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

- [Навигация диаграммасы](docs/ui/navigation.png) ([drawio](docs/ui/navigation.drawio))
- [01. Кіру экраны](docs/ui/screens/01-login.png) ([drawio](docs/ui/screens/01-login.drawio))
- [02. Басты бет](docs/ui/screens/02-home.png) ([drawio](docs/ui/screens/02-home.drawio))
- [03. URL тексеру формасы](docs/ui/screens/03-request-form.png) ([drawio](docs/ui/screens/03-request-form.drawio))
- [04. Қате экраны (Error State)](docs/ui/screens/04-error-state.png) ([drawio](docs/ui/screens/04-error-state.drawio))
- [05. Тексерулер тізімі](docs/ui/screens/05-requests-list.png) ([drawio](docs/ui/screens/05-requests-list.png))
- [06. Профиль және аналитика](docs/ui/screens/06-analytics-profile.png) ([drawio](docs/ui/screens/06-analytics-profile.drawio))
- [Интерфейсті бағалау есебі](docs/ui/evaluation.md)

### Сәйкестік кестесі

| Экран | README талабы | SQL кестесі | Қолданылатын бағандар |
| :--- | :--- | :--- | :--- |
| **1. Кіру экраны** | Т1, Т5 | `users` | `email`, `password_hash` |
| **2. Басты бет** | Т1, Т2 | `url_checks` | `original_url`, `status` |
| **3. URL тексеру формасы** | Т2, Т3 | `url_checks` | `original_url`, `source_type`, `checked_at` |
| **4. Қате экраны** | Т3, Т4 | `url_checks` | `original_url` (валідация қатесі) |
| **5. Тексерулер тізімі** | Т4, Т5 | `url_checks` | `id`, `original_url`, `risk_score`, `status` |
| **6. Профиль және аналитика**| Т5, Т6 | `users`, `url_checks` | `full_name`, `status` (GROUP BY) |

### Түстер кестесі (`status` / `color_code`)

| Мәртебе (`status`) | Түс атауы | HEX коды | Қолданылуы |
| :--- | :--- | :--- | :--- |
| **approved** | Жасыл | `#28a745` | Қауіпсіз сілтемелер мен индикаторлар |
| **pending** | Сары | `#ffc107` | Тексерілуде тұрған күмәнді сілтемелер |
| **rejected** | Қызыл | `#dc3545` | Фішингтік және қауіпті сілтемелер |
| **Негізгі әрекет** | Көк | `#007bff` | Батырмалар мен тақырыптар |
| **Фон / Мәтән** | Ақ / Сұр | `#f8f9fa` / `#212529` | Жұмыс аймағының фоны мен негізгі мәтін |
