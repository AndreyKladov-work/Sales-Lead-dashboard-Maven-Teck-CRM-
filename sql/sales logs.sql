SELECT ROW_NUMBER() OVER (ORDER BY step_date NULLS FIRST, opportunity_id) AS row_id,
	step_date,
	CASE 
		WHEN EXTRACT(MONTH FROM step_date) BETWEEN 1 AND 3 THEN 1
		WHEN EXTRACT(MONTH FROM step_date) BETWEEN 4 AND 6 THEN 2
		WHEN EXTRACT(MONTH FROM step_date) BETWEEN 7 AND 9 THEN 3
		WHEN EXTRACT(MONTH FROM step_date) BETWEEN 10 AND 12 THEN 4
	END AS step_quart,
	CASE EXTRACT(ISOYEAR FROM step_date) 
		WHEN 2017 THEN EXTRACT(WEEK FROM step_date) 
		WHEN 2016 THEN EXTRACT(WEEK FROM step_date) - 53
	END AS week_nomber,
	CASE EXTRACT(ISODOW FROM step_date)
        WHEN 1 THEN '1 Пн'
        WHEN 2 THEN '2 Вт'
        WHEN 3 THEN '3 Ср'
        WHEN 4 THEN '4 Чт'
        WHEN 5 THEN '5 Пт'
        WHEN 6 THEN '6 Сб'
        WHEN 7 THEN '7 Вс'
    END AS day_of_week,
	opportunity_id,
	sales_agent,
	product,
	account,
	deal_stage,
	sales_price,
	close_value
FROM (SELECT NULL AS step_date,
		opportunity_id,
		sales_agent,
		product,
		account,
		'Prospecting' AS deal_stage,
		NULL::int AS sales_price,
		NULL::int AS close_value
	FROM sales_pipeline
		JOIN products USING(product)
	UNION
	SELECT generated_date AS step_date,
		opportunity_id,
		sales_agent,
		product,
		account,
		'Engaging' AS deal_stage,
		sales_price,
		NULL::int AS close_value
	FROM (SELECT generate_series(
				MIN(engage_date), 
				MAX(close_date), 
				'1 day'::interval
				)::date AS generated_date
		FROM sales_pipeline) AS generated_date
		JOIN sales_pipeline
			ON generated_date.generated_date = sales_pipeline.engage_date
		JOIN products USING(product)
	UNION
	SELECT generated_date AS step_date,
		opportunity_id,
		sales_agent,
		product,
		account,
		deal_stage AS deal_stage,
		sales_price,
		close_value
	FROM (SELECT generate_series(
				MIN(engage_date), 
				MAX(close_date), 
				'1 day'::interval
				)::date AS generated_date
		FROM sales_pipeline) AS generated_date
		JOIN sales_pipeline
			ON generated_date.generated_date = sales_pipeline.close_date
		JOIN products USING(product)) AS logs_data;