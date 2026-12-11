"""教材のルートで python 実習/台帳を照合.py を実行し、表示されるURLを開く。"""
import csv
import sqlite3
from contextlib import closing
from html import escape
from http.server import BaseHTTPRequestHandler, HTTPServer
from pathlib import Path
from urllib.parse import parse_qs, urlsplit

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data/あおばレンタル"
SQL = ROOT / "実習/演習SQL"

# 見出し、入力欄のラベル、初期値、実行する読取SQL
TASKS = {
    "order": ("注文を特定する", "注文番号", "R101",
              "SELECT * FROM 注文 WHERE 注文番号 = :v"),
    "request": ("問い合わせ票を開く", "設問", "Q03",
                "SELECT * FROM 問い合わせ票 WHERE 設問 = :v"),
    "items": ("注文と明細を対応づける", "注文番号", "R101",
              "SELECT 注文番号, 機器番号, 状態 FROM 貸出明細 WHERE 注文番号 = :v"),
    "status": ("状態で機器を絞る", "状態", "貸出中",
               "SELECT 機器番号, 状態 FROM 貸出明細 WHERE 状態 = :v ORDER BY 機器番号"),
    "count": ("条件と件数を照合する", "状態", "貸出中",
              "SELECT COUNT(*) AS 全明細, COUNT(CASE WHEN 状態 = :v THEN 1 END) AS 条件一致 FROM 貸出明細"),
    "start": ("貸出開始の一行を読む", "注文番号", "R101",
              "SELECT * FROM AOBA_STARTS WHERE 注文番号 = :v"),
    "days": ("開始日別に台数を数える", "開始月", "2026-12",
             "SELECT 開始日, COUNT(*) AS 台数 FROM AOBA_STARTS WHERE SUBSTR(開始日,1,7) = :v GROUP BY 開始日 ORDER BY 開始日"),
    "month": ("開始月で注文を分ける", "開始月", "2026-11",
              "SELECT 注文番号, 開始日 FROM 注文 WHERE SUBSTR(開始日,1,7) = :v ORDER BY 注文番号"),
    "invoice": ("請求の状態と金額を読む", "請求月", "2026-12",
                "SELECT 請求番号, 注文番号, 状態, 延長料円 FROM 請求 WHERE SUBSTR(請求日,1,7) = :v ORDER BY 請求番号"),
    "exists": ("延長した注文を一度ずつ数える", "開始月", "2026-11",
               """SELECT o.注文番号, CASE WHEN EXISTS
 (SELECT 1 FROM 請求 i WHERE i.注文番号 = o.注文番号 AND i.状態 = '確定')
 THEN 1 ELSE 0 END AS 延長あり FROM 注文 o
 WHERE SUBSTR(o.開始日,1,7) = :v ORDER BY o.注文番号"""),
    "ratio": ("開始月ごとの延長率を求める", "", "", (SQL/"16_延長率.sql").read_text(encoding="utf-8-sig").strip()),
    "sales": ("確定した延長料を検算する", "請求月", "2026-12",
              "SELECT SUM(延長料円) AS 確定延長料円 FROM 請求 WHERE SUBSTR(請求日,1,7) = :v AND 状態 = '確定'"),
    "axis": ("請求日と貸出開始日を並べる", "請求月", "2026-12",
             """SELECT i.注文番号, o.開始日, i.請求日, i.延長料円 FROM 請求 i JOIN 注文 o ON o.注文番号 = i.注文番号
 WHERE i.状態 = '確定' AND SUBSTR(i.請求日,1,7) = :v ORDER BY i.注文番号"""),
    "booking": ("予約の状態と日付を調べる", "機器番号", "PJ01",
                "SELECT 予約番号, 状態, 開始日, 終了日 FROM 予約 WHERE 機器番号 = :v ORDER BY 開始日"),
    "desk": ("希望日ごとの判定を読む", "注文番号", "R101",
             "SELECT 希望返却日, 競合件数, 判定, 追加料金円 FROM AOBA_DESK WHERE 注文番号 = :v ORDER BY 希望返却日"),
    "score": ("採点表の根拠を照合する", "設問", "Q01",
              "SELECT 設問, 期待対応, 追加料金円, 根拠 FROM 採点表 WHERE 設問 = :v"),
    "six": ("六件の入力を揃える", "", "", "SELECT 設問, 注文番号, 希望返却日 FROM 問い合わせ票 ORDER BY 設問"),
    "handoff": ("受付票と根拠を突き合わせる", "設問", "Q02",
                """SELECT q.設問, q.注文番号, q.希望返却日, a.期待対応, a.根拠
 FROM 問い合わせ票 q JOIN 採点表 a ON q.設問 = a.設問 WHERE q.設問 = :v"""),
}

def load_database():
    db = sqlite3.connect(":memory:")
    db.executescript((DATA/"台帳/初期投入.sql").read_text(encoding="utf-8-sig").replace("VARCHAR2(64 CHAR)", "TEXT").replace("COMMIT;", ""))
    db.executescript("CREATE TABLE DUAL (dummy TEXT); INSERT INTO DUAL VALUES ('X');")
    for f in [SQL/"15_日別集計.sql", SQL/"25_窓口照会.sql"]:
        db.executescript(f.read_text(encoding="utf-8-sig"))
    for table, path in [("問い合わせ票", DATA/"問い合わせ票.csv"), ("採点表", DATA/"検証/採点表.csv")]:
        with path.open(encoding="utf-8-sig", newline="") as f:
            rows = csv.reader(f)
            fields = next(rows)
            db.execute(f"CREATE TABLE {table} ({','.join(fields)})")
            db.executemany(f"INSERT INTO {table} VALUES ({','.join('?' for _ in fields)})", rows)
    db.execute("PRAGMA query_only=ON")
    return db

STYLE = """*{box-sizing:border-box}body{margin:0;background:#f6f6f1;color:#243a37;font:17px/1.6 'Yu Gothic',sans-serif}
main{max-width:810px;padding:30px 35px;margin:auto;background:white;min-height:100vh}h1{font-size:23px;margin:0 0 22px}h2{font-size:19px;margin:14px 0 8px}
label{font-weight:bold;display:block}select,input,button{font:inherit;border:1px solid #80928a;padding:5px 10px;border-radius:4px}
input{width:180px}button{background:#225e52;color:white;margin-left:6px}select{width:100%}pre{font:14px/1.5 Consolas,'Yu Gothic',monospace;white-space:pre-wrap;background:#eef3ef;padding:12px}
th,td{border-bottom:1px solid #ccd9d3;text-align:left;padding:5px 12px}th{background:#e3ede7}table{width:100%;border-collapse:collapse}p{margin:5px 0}"""

def panel(args, db):
    key = args.get("exercise", ["order"])[0]
    title, label, default, sql = TASKS[key]
    value = args.get("value", [default])[0]
    options = "".join(f'<option value="{k}" {"selected" if k == key else ""}>{escape(v[0])}</option>' for k,v in TASKS.items())
    form = f'<form><label for="ex">演習を選ぶ</label><select id="ex" name="exercise" onchange="location.search=new URLSearchParams({{exercise:this.value}})">{options}</select><h2>{escape(title)}</h2>'
    if label:
        form += f'<label for="value">{label}</label><input id="value" name="value" value="{escape(value,quote=True)}">'
    form += '<button type="submit" name="run" value="1">照合する</button></form>'
    result = ""
    if "run" in args:
        cur = db.execute(sql, {"v":value})
        headers = "".join("<th>"+escape(c[0])+"</th>" for c in cur.description)
        rows = cur.fetchall()
        cells = "".join("<tr>"+"".join("<td>"+escape(str(v) if v is not None and v!="" else "—")+"</td>" for v in row)+"</tr>" for row in rows)
        result=f'<section><h2>照合結果　{len(rows)}件</h2><table><thead><tr>{headers}</tr></thead><tbody>{cells}</tbody></table></section>'
    return f'<!doctype html><html lang="ja"><meta charset="utf-8"><title>あおばレンタルの台帳照合</title><style>{STYLE}</style><main><h1>あおばレンタルの台帳照合</h1>{form}{result}<details><summary>実行するSQL</summary><pre>{escape(sql)}</pre></details></main></html>'.encode()

class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        path = urlsplit(self.path)
        if path.path != "/":
            self.send_error(404)
            return
        try:
            body = panel(parse_qs(path.query,keep_blank_values=True), self.server.db)
        except KeyError:
            self.send_error(400)
            return
        self.send_response(200)
        self.send_header("Content-Type","text/html; charset=utf-8")
        self.send_header("Content-Length",str(len(body)))
        self.end_headers()
        self.wfile.write(body)

if __name__=="__main__":
    with closing(load_database()) as db, HTTPServer(("127.0.0.1", 8768), Handler) as server:
        server.db = db
        print("ブラウザーで http://127.0.0.1:8768/ を開いてください。終了は Ctrl+C。",flush=True)
        try:
            server.serve_forever()
        except KeyboardInterrupt:
            pass
