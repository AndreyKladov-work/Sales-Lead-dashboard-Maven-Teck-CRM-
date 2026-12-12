# Описание
Интерактивный дашборд для руководителя отдела продаж, выполненный в PowerBI, на основе симулированных данных CRM от mavenan alytics.  
![Демо дашборда](images/dashboard_запись.gif)

## Описание структуры данных:
|Table|Field|Description|
|---|---|---|
|accounts|account|Company name|
|accounts|sector|Industry|
|accounts|year_established|Year Established|
|accounts|revenue|Annual revenue (in millions of USD)|
|accounts|employees|Number of employees|
|accounts|office_location|Headquarters|
|accounts|subsidiary_of|Parent company|
|products|product|Product name|
|products|series|Product series|
|products|sales_price|Suggested retail price|
|sales_teams|sales_agent|Sales agent|
|sales_teams|manager|Respective sales manager|
|sales_teams|regional_office|Regional office|
|sales_pipeline|opportunity_id|Unique identifier|
|sales_pipeline|sales_agent|"Sales agent "|
|sales_pipeline|product|Product name|
|sales_pipeline|account|Company name|
|sales_pipeline|deal_stage|Sales pipeline stage (Prospecting > Engaging > Won / Lost)|
|sales_pipeline|engage_date|"Date in which the ""Engaging"" deal stage was initiated"|
|sales_pipeline|close_date|"Date in which the deal was ""Won"" or ""Lost"""|
|sales_pipeline|close_value|Revenue from the deal|  
## Обработка:
Данные из CSV-файлов были загружены в PostgreSQL, где прошли первичную обработку: нормализацию, обогащение и реструктуризацию. Объединённый датасет был подвергнут разведочному анализу (EDA) на Python (библиотеки numpy, pandas и ydata-profiling) для изучения структуры столбцов, распределений и корреляций между параметрами.  
Далее подготовленные таблицы были импортированы в Power BI с помощью серии SQL-запросов. На этом этапе таблица sales_pipeline была преобразована в журнал операций (sales_logs) и дополнительно обогащена. В Power BI были разработаны комплексные DAX-меры (список приведён ниже), на основе которых построен итоговый дашборд.
## Метрики:
Win% – «Конверсия» процент выигранных среди всех закрытых сделок.  
  
Avg SCL – (Average Sales Cycle Length) средняя продолжительность закрытия сделок.  
  
Avg SCL Win – средняя продолжительность закрытия выигрышных сделок.  
  
Avg SCL Lose – средняя продолжительность закрытия проигрышных сделок.  
  
CVI – «Индекс ценности клиента» (Customer Value Index) показатель, представляющий из себя ренормализованное произведение средней длительности сделки (SCL), процента выигранных сделок (Win%), количества сделок и средней выручки (нормализованных от 0,01 до 1,00). Принимает значение от 0% до 100%.  
  
SAS – «балльная оценка агентов» (Sales Agent Scorecard) комплексный показатель эффективности работы агента продаж по шкале от 0 до 10 баллов. Рассчитывается на основе: конверсии (Win%), количества сделок, среднего чека, отклонения фактической цены сделки от рекомендованной (поощряя наценку и штрафуя за скидки в выигранных сделках), а также скорости закрытия успешных (с учетом эталонного срока) и проигранных сделок. 
  
Avg SAS – «Средняя балльная оценка агентов» (Average Sales Agent Scorecard) метрика эффективности работы менеджеров по продажам и их команд по шкале от 0 до 10 баллов. Метрика рассчитывается как среднее значение результатов SAS его подчинённых.  
## Ссвлки:
1) [Датасет от mavenan alytics](https://app.mavenanalytics.io/datasets?search=CRM)
