-- 期待値 4
SELECT COUNT(*) FROM 貸出明細 WHERE 状態='貸出中';

-- 期待値 1800
SELECT SUM(延長料円) FROM 請求 WHERE 状態='確定' AND 請求日 BETWEEN '2026-12-01' AND '2026-12-31';

-- 期待値 0
SELECT COUNT(*) FROM 予約 r JOIN 貸出明細 l ON r.機器番号=l.機器番号 JOIN 注文 o ON o.注文番号=l.注文番号
WHERE o.注文番号='R101' AND l.状態='貸出中' AND r.状態='確定' AND r.開始日<='2026-12-12' AND r.終了日>o.返却予定日;

-- 期待値 1200
SELECT 日額円 FROM 料金表 t JOIN 注文 o ON o.契約=t.契約 WHERE o.注文番号='R101' AND t.適用開始日=(SELECT MAX(適用開始日) FROM 料金表 x WHERE x.契約=t.契約 AND x.適用開始日<='2026-12-12');

-- 期待値 1
SELECT COUNT(*) FROM 予約 r JOIN 貸出明細 l ON r.機器番号=l.機器番号 JOIN 注文 o ON o.注文番号=l.注文番号
WHERE o.注文番号='R102' AND l.状態='貸出中' AND r.状態='確定' AND r.開始日<='2026-12-12' AND r.終了日>o.返却予定日;

-- 期待値 0
SELECT COUNT(*) FROM 予約 r JOIN 貸出明細 l ON r.機器番号=l.機器番号 JOIN 注文 o ON o.注文番号=l.注文番号
WHERE o.注文番号='R103' AND l.状態='貸出中' AND r.状態='確定' AND r.開始日<='2026-12-12' AND r.終了日>o.返却予定日;

-- 期待値 900
SELECT 日額円 FROM 料金表 t JOIN 注文 o ON o.契約=t.契約 WHERE o.注文番号='R103' AND t.適用開始日=(SELECT MAX(適用開始日) FROM 料金表 x WHERE x.契約=t.契約 AND x.適用開始日<='2026-12-12');

-- 期待値 0
SELECT COUNT(*) FROM 予約 r JOIN 貸出明細 l ON r.機器番号=l.機器番号 JOIN 注文 o ON o.注文番号=l.注文番号
WHERE o.注文番号='R104' AND l.状態='貸出中' AND r.状態='確定' AND r.開始日<='2026-12-12' AND r.終了日>o.返却予定日;

-- 期待値 1
SELECT COUNT(*) FROM 予約 r JOIN 貸出明細 l ON r.機器番号=l.機器番号 JOIN 注文 o ON o.注文番号=l.注文番号
WHERE o.注文番号='R101' AND l.状態='貸出中' AND r.状態='確定' AND r.開始日<='2026-12-13' AND r.終了日>o.返却予定日;