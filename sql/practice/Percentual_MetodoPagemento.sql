With contagem AS (
 
 SELECT *,
 		CASE
	    	WHEN o."Order_Status" = 'Delivered' THEN  'Finalizado'
			WHEN o."Order_Status" = 'Canceled' THEN 'Cancelado'
			ELSE 'Em andamento'
		END status,
		CASE 
			WHEN (o."Order_Delivered_Customer_Date" <= o."Order_Estimated_Delivery_Date" ) THEN 'No Prazo'
			WHEN (o."Order_Delivered_Customer_Date" > o."Order_Estimated_Delivery_Date" ) THEN 'Atrasado'
			ELSE 'Nao entregue'
		END Prazo_Entrega
FROM staging.orders o
), 
Classificao_Produtos AS (
	SELECT *, 
		   CASE 
		   		WHEN oi."Price" <= 100 THEN 'Baixo Valor'
				WHEN oi."Price" <= 500 THEN 'Medio Valor'
				ELSE 'Alto Valor'
			END Classificao_Preco,
			CASE 
				WHEN (oi."Freight_Value" / NULLIF(oi."Price",0)) <= 0.10 THEN 'Frete Baixo'
				WHEN (oi."Freight_Value" / NULLIF(oi."Price",0)) <= 0.20 THEN 'Frete Moderado'
				ELSE 'Frete Elevado'
			END Flag_Frete
	FROM staging.order_items oi
), Pagamentos AS (
	SELECT *,
			CASE
				WHEN p."Payment_Type" =  'Credit_Card' THEN 'Cartão'
				WHEN p."Payment_Type" =  'Boleto' THEN 'Boleto'
				WHEN p."Payment_Type" =  'Voucher' THEN 'Voucher'
				ELSE 'Outros'
			END Metodo_Pagamento
	FROM 
	staging.order_payments p
)

SELECT ROUND(COUNT(*) * 100 / (SELECT COUNT(*) FROM Pagamentos),2) as Percentual, Metodo_Pagamento
FROM Pagamentos
GROUP BY Metodo_Pagamento
ORDER BY Percentual DESC
