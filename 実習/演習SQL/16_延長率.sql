WITH 注文別 AS (
  SELECT SUBSTR(o.開始日,1,7) AS 開始月,
         CASE WHEN EXISTS (
           SELECT 1 FROM 請求 i
           WHERE i.注文番号=o.注文番号 AND i.状態='確定'
         ) THEN 1 ELSE 0 END AS 延長あり
  FROM 注文 o
)
SELECT 開始月, COUNT(*) AS 注文数, SUM(延長あり) AS 延長件数,
       ROUND(100.0*SUM(延長あり)/COUNT(*),1) AS 延長率パーセント
FROM 注文別 GROUP BY 開始月 ORDER BY 開始月;
