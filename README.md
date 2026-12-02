<<<<<<< HEAD
# Фишингтік URL-сілтемелерді анықтау жүйесі (Phishing URL Detector)

Машиналық оқыту алгоритмдері мен жүйелік талдау негізінде веб-сілтемелердегі фишингтік шабуылдарды автоматты түрде анықтайтын және талдайтын интеллектуалды веб-қосымша. Жүйе күмәнді сілтемелерді тексереді, қауіп деңгейін болжайды және пайдаланушылар мен талдаушыларға есеп береді.

## Пайдаланушылар
- Пайдаланушы (User)
- Талдаушы (Analyst)
- Жүйе әкімшісі (Admin)

## Талаптар
1. Пайдаланушы тексергіші келетін күмәнді URL-сілтемені веб-интерфейске енгізіп, сканерлеуге жібереді.
2. Жүйе енгізілген сілтеменің синтаксистік және домендік белгілерін автоматты түрде бөліп алады.
3. Машиналық оқыту моделі сілтемені талдап, оны «Қауіпсіз» немесе «Фишингтік» деп жіктейді.
4. Пайдаланушы экраннан тексеру нәтижесін, қауіп деңгейін және егжей-тегжейлі есепті көреді.
5. Тіркелген пайдаланушы өзінің бұрын тексерген сілтемелер тарихын жеке кабинетінде қарай алады.
6. Жүйе әкімшісі пайдаланушылар жіберген сілтемелерді тексеріп, деректер базасын жаңартады және ML моделін баптайды.

## Құжаттама
- [Activity: URL тексеру](docs/analysis/activity-check-url.png)
- [Sequence: URL тексеру](docs/analysis/sequence-check-url.png)
- [DFD: контекстік диаграмма](docs/analysis/dfd-context.png) ([drawio](docs/analysis/dfd-context.drawio))
- [DFD: 0-деңгейлі диаграмма](docs/analysis/dfd-level0.png) ([drawio](docs/analysis/dfd-level0.drawio))
- [DFD: 1-деңгейлі диаграмма](docs/analysis/dfd-level1.png) ([drawio](docs/analysis/dfd-level1.png))
- [ERD: деректер қорының моделі](docs/database/erd.png) ([drawio](docs/database/erd.drawio))
- [SQL: деректер қорының схемасы және INSERT](docs/database/schema.sql)
- [SQL: сұраныстар JOIN және GROUP BY](docs/database/queries.sql)
- [SQL: сұраныстар нәтижесі](docs/database/query-results.png)

## Интерфейс

### Навигация және экран макеттері
- [Навигация диаграммасы](docs/ui/navigation.png) ([drawio](docs/ui/navigation.drawio))
- [01. Кіру экраны](docs/ui/screens/01-login.png) ([drawio](docs/ui/screens/01-login.drawio))
- [02. Басты бет (Аналитика кабинеті)](docs/ui/screens/02-home.png) ([drawio](docs/ui/screens/02-home.drawio))
- [03. URL тексеру формасы (Sequence)](docs/ui/screens/03-request-form.png) ([drawio](docs/ui/screens/03-request-form.drawio))
- [04. Қате хабарламасы (Sequence alt)](docs/ui/screens/04-error-state.png) ([drawio](docs/ui/screens/04-error-state.drawio))
- [05. Өтінімдер тізімі және ЖИ тәуекел бағасы](docs/ui/screens/05-requests-list.png) ([drawio](docs/ui/screens/05-requests-list.drawio))
- [06. Аналитикалық есеп және профиль](docs/ui/screens/06-analytics-profile.png) ([drawio](docs/ui/screens/06-analytics-profile.drawio))
- [Интерфейсті бағалау есебі](docs/ui/evaluation.md)

### Түстер палитрасы және `status` мәндерінің түстер кестесі

| Түс атауы | HEX коды | Қолданылу мақсаты / `schema.sql` `status` мәні |
| :--- | :--- | :--- |
| Көк (Primary) | `#1E40AF` | Негізгі әрекет батырмалары мен экран тақырыптары |
| Бейтарап сұр-ақ | `#F8FAFC` | Фон, енгізу өрістері және ақпараттық карточкалар |
| Сары (Warning) | `#D97706` | `url_checks.status = 'suspicious'` (Күдікті сілтеме) |
| Жасыл (Success) | `#16A34A` | `url_checks.status = 'safe'` (Қауіпсіз сілтеме) |
| Қызыл (Danger) | `#DC2626` | `url_checks.status = 'phishing'` (Бұғатталған фишинг) |

### Экрандар, талаптар және деректер қорының сәйкестік кестесі

| Экран | Талап (README) | Кесте ( `schema.sql` ) | Бағандар |
| :--- | :--- | :--- | :--- |
| `01-login` | T1 | `users` | `iin` , `email` , `role` |
| `02-home` | T1, T6 | `users` , `url_checks` | `original_url` , `source_type` , `status` , `check_date` |
| `03-request-form` | T2, T3, T4 | `url_checks` , `detection_results` | `url_id` , `source_type` , `original_url` , `notes` , `check_date` |
| `04-error-state` | T3 | `url_checks` , `users` | `original_url` , `source_type` |
| `05-requests-list` | T4, T5, T6 | `url_checks` , `detection_results` , `blacklist` | `original_url` , `status` , `risk_score` , `risk_level` |
| `06-analytics-profile` | T7, T8 | `url_checks` , `users` | `status` , `full_name` , `iin` , `email` , `role` |
=======
>>>>>>> ui-design
- **T7 (Navigation & Flow):** Ensure seamless transition between all system screens, including dedicated back buttons (`←`) on secondary screens (such as `05-requests-list` and `06-analytics-profile`).
- **T8 (Verdict Consistency & Data Integrity):** Standardize all detection verdicts strictly to `legitimate` and `phishing`, aligning UI tables with database schemas (`schema.sql`).
