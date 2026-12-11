-- SQLcl / SQL*Plus 用。研修用スキーマに接続し、UTF-8でスクリプトを実行する。
-- OracleのDDLは暗黙コミットされる。途中で停止した場合は作成済みオブジェクトを確認する。
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK
SET DEFINE OFF
SELECT USER AS 接続ユーザー FROM DUAL;
DECLARE
  existing_names VARCHAR2(2000);
BEGIN
  SELECT LISTAGG(object_name, ', ') WITHIN GROUP (ORDER BY object_name)
    INTO existing_names FROM user_objects
    WHERE object_name IN ('注文','貸出明細','予約','料金表','請求','AOBA_STARTS','AOBA_DESK');
  IF existing_names IS NOT NULL THEN
    RAISE_APPLICATION_ERROR(-20001, '同名オブジェクトがあるため開始前に停止: ' || existing_names);
  END IF;
END;
/

-- Oracle SQL。空の研修用スキーマで一度実行。日付は YYYY-MM-DD 形式の文字列。
CREATE TABLE 注文 (注文番号 VARCHAR2(64 CHAR), 契約 VARCHAR2(64 CHAR), 開始日 VARCHAR2(64 CHAR), 返却予定日 VARCHAR2(64 CHAR));
CREATE TABLE 貸出明細 (注文番号 VARCHAR2(64 CHAR), 機器番号 VARCHAR2(64 CHAR), 状態 VARCHAR2(64 CHAR));
CREATE TABLE 予約 (予約番号 VARCHAR2(64 CHAR), 機器番号 VARCHAR2(64 CHAR), 開始日 VARCHAR2(64 CHAR), 終了日 VARCHAR2(64 CHAR), 状態 VARCHAR2(64 CHAR));
CREATE TABLE 料金表 (適用開始日 VARCHAR2(64 CHAR), 契約 VARCHAR2(64 CHAR), 日額円 NUMBER);
CREATE TABLE 請求 (請求番号 VARCHAR2(64 CHAR), 注文番号 VARCHAR2(64 CHAR), 請求日 VARCHAR2(64 CHAR), 状態 VARCHAR2(64 CHAR), 延長料円 NUMBER);
INSERT INTO 注文 VALUES ('R101', '標準', '2026-12-09', '2026-12-11');
INSERT INTO 注文 VALUES ('R102', '標準', '2026-12-09', '2026-12-11');
INSERT INTO 注文 VALUES ('R103', '法人', '2026-12-10', '2026-12-11');
INSERT INTO 注文 VALUES ('R104', '個別契約', '2026-12-10', '2026-12-11');
INSERT INTO 注文 VALUES ('R105', '標準', '2026-11-25', '2026-11-29');
INSERT INTO 注文 VALUES ('R106', '標準', '2026-11-27', '2026-11-30');
INSERT INTO 注文 VALUES ('R107', '法人', '2026-11-28', '2026-11-30');
INSERT INTO 注文 VALUES ('R108', '標準', '2026-12-01', '2026-12-03');
INSERT INTO 貸出明細 VALUES ('R101', 'PJ01', '貸出中');
INSERT INTO 貸出明細 VALUES ('R101', 'SC01', '取消');
INSERT INTO 貸出明細 VALUES ('R102', 'PJ02', '貸出中');
INSERT INTO 貸出明細 VALUES ('R103', 'PJ03', '貸出中');
INSERT INTO 貸出明細 VALUES ('R104', 'PJ04', '貸出中');
INSERT INTO 貸出明細 VALUES ('R105', 'PJ01', '返却済');
INSERT INTO 貸出明細 VALUES ('R106', 'PJ02', '返却済');
INSERT INTO 貸出明細 VALUES ('R107', 'PJ03', '返却済');
INSERT INTO 貸出明細 VALUES ('R108', 'PJ01', '返却済');
INSERT INTO 予約 VALUES ('B01', 'PJ02', '2026-12-12', '2026-12-14', '確定');
INSERT INTO 予約 VALUES ('B02', 'PJ01', '2026-12-12', '2026-12-12', '取消');
INSERT INTO 予約 VALUES ('B03', 'PJ01', '2026-12-13', '2026-12-14', '確定');
INSERT INTO 料金表 VALUES ('2026-11-01', '標準', 1000);
INSERT INTO 料金表 VALUES ('2026-11-01', '法人', 800);
INSERT INTO 料金表 VALUES ('2026-12-01', '標準', 1200);
INSERT INTO 料金表 VALUES ('2026-12-01', '法人', 900);
INSERT INTO 請求 VALUES ('I01', 'R105', '2026-11-30', '確定', 1000);
INSERT INTO 請求 VALUES ('I02', 'R106', '2026-12-01', '確定', 1000);
INSERT INTO 請求 VALUES ('I03', 'R107', '2026-12-01', '確定', 800);
INSERT INTO 請求 VALUES ('I04', 'R108', '2026-12-05', '取消', 1200);
COMMIT;
-- 研修スキーマで初回のみ作成する。取消以外の貸出明細1行が開始1台を表す。
CREATE VIEW AOBA_STARTS AS
SELECT o.開始日, o.注文番号, l.機器番号
FROM 注文 o JOIN 貸出明細 l ON l.注文番号 = o.注文番号
WHERE l.状態 IN ('貸出中','返却済');

SELECT 開始日, COUNT(*) AS 開始台数
FROM AOBA_STARTS GROUP BY 開始日 ORDER BY 開始日;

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

SELECT '注文' AS 対象, COUNT(*) AS 件数, 8 AS 期待値 FROM 注文
UNION ALL SELECT '貸出明細', COUNT(*), 9 FROM 貸出明細
UNION ALL SELECT '予約', COUNT(*), 3 FROM 予約
UNION ALL SELECT '料金表', COUNT(*), 4 FROM 料金表
UNION ALL SELECT '請求', COUNT(*), 4 FROM 請求
UNION ALL SELECT 'AOBA_STARTS', COUNT(*), 8 FROM AOBA_STARTS
UNION ALL SELECT 'AOBA_DESK', COUNT(*), 8 FROM AOBA_DESK;
