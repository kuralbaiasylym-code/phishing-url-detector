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
- Activity диаграммасы: URL тексеру ([drawio](docs/analysis/activity-check-url.drawio) / [png](docs/analysis/activity-check-url.png))
- Sequence диаграммасы: URL тексеру ([drawio](docs/analysis/sequence-check-url.drawio) / [png](docs/analysis/sequence-check-url.png))
- Контекстік DFD диаграммасы ([drawio](docs/analysis/dfd-context.drawio) / [png](docs/analysis/dfd-context.png))
- 0-деңгей DFD диаграммасы ([drawio](docs/analysis/dfd-level0.drawio) / [png](docs/analysis/dfd-level0.png))
- 1-деңгей DFD диаграммасы ([drawio](docs/analysis/dfd-level1.drawio) / [png](docs/analysis/dfd-level1.png))
- ERD диаграммасы ([drawio](docs/database/erd.drawio) / [png](docs/database/erd.png))
- База схемасы және INSERT ([schema.sql](docs/database/schema.sql))
- SQL сұраныстары (JOIN және GROUP BY) ([queries.sql](docs/database/queries.sql))
- SQL сұраныстарының нәтижесі ([query-results.png](docs/database/query-results.png))

## Интерфейс

### Навигация және экран макеттері
- Навигация диаграммасы ([drawio](docs/ui/navigation.drawio) / [png](docs/ui/navigation.png))
- 01. Кіру экраны ([drawio](docs/ui/screens/01-login.drawio) / [png](docs/ui/screens/01-login.png))
- 02. Басты бет (Аналитика кабинеті) ([drawio](docs/ui/screens/02-home.drawio) / [png](docs/ui/screens/02-home.png))
- 03. URL тексеру формасы ([drawio](docs/ui/screens/03-request-form.drawio) / [png](docs/ui/screens/03-request-form.png))
- 04. Қате хабарламасы ([drawio](docs/ui/screens/04-error-state.drawio) / [png](docs/ui/screens/04-error-state.png))
- 05. Тексеру тарихы және ЖИ болжамы ([drawio](docs/ui/screens/05-requests-list.drawio) / [png](docs/ui/screens/05-requests-list.png))
- 06. Қара тізім және Профиль ([drawio](docs/ui/screens/06-analytics-profile.drawio) / [png](docs/ui/screens/06-analytics-profile.png))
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
