SELECT *
FROM (
    SELECT
        "Product_Id",
        ROUND(SUM("Price")::numeric,2) AS Receita,
        ROUND(AVG("Price")::numeric,2) AS Media
    FROM staging.order_items
    GROUP BY "Product_Id"
) AS produtos

WHERE produtos.Receita > 10000
AND produtos.Media < (
    SELECT ROUND(AVG(teste.media)::numeric,2)
    FROM (
        SELECT
            "Product_Id",
            ROUND(AVG("Price")::numeric,2) AS media
        FROM staging.order_items
        GROUP BY "Product_Id"
    ) AS teste
);