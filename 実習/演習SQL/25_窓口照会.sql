-- 研修データ専用。12月11日返却予定の貸出中の機器を、12日または13日まで延長する試算。
CREATE VIEW AOBA_DESK AS
WITH 教材日付 AS (
  SELECT '2026-12-12' AS 日 FROM DUAL UNION ALL SELECT '2026-12-13' FROM DUAL
), 候補 AS (
  SELECT o.注文番号, l.機器番号, o.契約, o.返却予定日, d.日 AS 希望返却日,
         (SELECT COUNT(*) FROM 予約 b WHERE b.機器番号=l.機器番号
            AND b.状態='確定' AND b.開始日<=d.日 AND b.終了日>o.返却予定日) AS 競合件数,
         (SELECT MIN(b.予約番号) FROM 予約 b WHERE b.機器番号=l.機器番号 AND b.状態='確定'
            AND b.開始日<=d.日 AND b.終了日>o.返却予定日) AS 競合予約例,
         (SELECT SUM(r.日額円) FROM 教材日付 e JOIN 料金表 r ON r.契約=o.契約
            WHERE e.日>o.返却予定日 AND e.日<=d.日
              AND r.適用開始日=(SELECT MAX(v.適用開始日) FROM 料金表 v
                                 WHERE v.契約=o.契約 AND v.適用開始日<=e.日)) AS 料金
  FROM 注文 o JOIN 貸出明細 l ON o.注文番号=l.注文番号 CROSS JOIN 教材日付 d
  WHERE l.状態='貸出中' AND o.返却予定日='2026-12-11'
)
SELECT 注文番号, 機器番号, 契約, 返却予定日, 希望返却日, 競合件数, 競合予約例,
       CASE WHEN 競合件数>0 THEN '延長不可' WHEN 料金 IS NULL THEN '担当者に照会'
            ELSE '延長可' END AS 判定,
       CASE WHEN 競合件数=0 THEN 料金 END AS 追加料金円
FROM 候補;

SELECT * FROM AOBA_DESK WHERE 注文番号='R101' ORDER BY 希望返却日;
