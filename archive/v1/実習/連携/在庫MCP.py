"""講師用の合成在庫ツール。MCP Python SDK（mcp 1.x、FastMCP）を使用する。
起動: python 在庫MCP.py。提供範囲はループバック。PAFからの接続には、
講師が管理する認証済みHTTPS経路を用意し、そのURLをMCP Serversに登録する。
"""
from datetime import date
from mcp.server.fastmcp import FastMCP

server = FastMCP("AobaRental", host="127.0.0.1")

@server.tool()
def check_booking(equipment: str, requested_date: str) -> dict:
    """PJ01〜PJ04の研修用確定予約を1日単位で調べる。日付はYYYY-MM-DD。"""
    day = date.fromisoformat(requested_date)
    if equipment not in {"PJ01", "PJ02", "PJ03", "PJ04"} or not date(2026,12,12) <= day <= date(2026,12,14):
        return {"status": "対象外", "equipment": equipment}
    reservations = [("PJ01","B03",13,14), ("PJ02","B01",12,14)]
    ids = [ref for unit,ref,start,end in reservations if unit==equipment and start<=day.day<=end]
    return {"equipment":equipment, "date":day.isoformat(), "status":"確定予約あり" if ids else "確定予約なし", "booking_ids":ids}

if __name__ == "__main__":
    server.run(transport="streamable-http")
