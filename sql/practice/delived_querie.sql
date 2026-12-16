SELECT pedidos."Product_Id", Quantidade_Pedidos FROM 
(SELECT "Product_Id", COUNT(DISTINCT "Order_Id") as Quantidade_Pedidos FROM staging.order_items GROUP BY "Product_Id") AS pedidos
WHERE Quantidade_Pedidos > 100
ORDER BY Quantidade_Pedidos DESC