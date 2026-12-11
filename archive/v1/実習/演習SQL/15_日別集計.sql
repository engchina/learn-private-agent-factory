-- 研修スキーマで初回のみ作成する。取消以外の貸出明細1行が開始1台を表す。
CREATE VIEW AOBA_STARTS AS
SELECT o.開始日, o.注文番号, l.機器番号
FROM 注文 o JOIN 貸出明細 l ON l.注文番号 = o.注文番号
WHERE l.状態 IN ('貸出中','返却済');

SELECT 開始日, COUNT(*) AS 開始台数
FROM AOBA_STARTS GROUP BY 開始日 ORDER BY 開始日;
