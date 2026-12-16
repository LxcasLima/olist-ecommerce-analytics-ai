
WITH Faturamento_Por_Estado AS (
	SELECT 
		   c."Customer_State",
   		   ROUND(SUM(oi."Price")::numeric, 2) AS Faturamento
	FROM staging.orders o
	JOIN staging.order_items oi ON oi."Order_Id" = o."Order_Id"
	JOIN staging.customers c ON c."Customer_Id" = o."Customer_Id"
	WHERE o."Order_Status" = 'Delivered'
	GROUP BY  c."Customer_State"
),
Classificao_Cidade AS (
	SELECT 
	"Customer_State",
	Faturamento,
	CASE 
		WHEN Faturamento < 5000 THEN 'Small'
		WHEN Faturamento < 50000 THEN 'Medium'
		WHEN Faturamento < 150000 THEN 'Almost'
		ELSE 'Big City'
	END AS Classificacao_Cidade
	FROM Faturamento_Por_Estado
),
Quantas_Cidade AS (
 SELECT Classificacao_Cidade,
 COUNT(Classificacao_Cidade)
 FROM Classificao_Cidade
 GROUP BY Classificacao_Cidade
),

Share_Estado AS (

SELECT "Customer_State",
		Faturamento,
		ROUND(Faturamento * 100 / SUM(Faturamento) OVER(),2) AS "%Share"
FROM Faturamento_Por_Estado
),

Importancia_Base AS (
	SELECT 
	"Customer_State",
	Faturamento,
	"%Share",
	CASE 
		WHEN "%Share" < 10 THEN 'medium'
		ELSE 'big'
	END AS Importancia
	FROM Share_Estado 
)

SELECT * FROM Importancia_Base
ORDER BY Faturamento DESC
