"""在庫MCP.py を起動してから、同じ仮想環境で実行する。"""
import asyncio
import json

from mcp import ClientSession
from mcp.client.streamable_http import streamablehttp_client


async def main():
    cases = [
        ("PJ01", "2026-12-12", []),
        ("PJ02", "2026-12-12", ["B01"]),
        ("PJ01", "2026-12-13", ["B03"]),
    ]
    async with streamablehttp_client("http://127.0.0.1:8000/mcp") as streams:
        async with ClientSession(streams[0], streams[1]) as session:
            await session.initialize()
            tools = await session.list_tools()
            print("公開ツール", ", ".join(tool.name for tool in tools.tools))
            if "check_booking" not in {tool.name for tool in tools.tools}:
                raise RuntimeError("在庫ツールが見つかりません")
            for unit, day, expected in cases:
                response = await session.call_tool(
                    "check_booking", {"equipment": unit, "requested_date": day}
                )
                if response.isError:
                    raise RuntimeError(f"{unit} {day} の照会に失敗しました")
                actual = json.loads(response.content[0].text)
                matches = (actual["equipment"] == unit and actual["date"] == day
                           and actual["booking_ids"] == expected)
                print(unit, day, actual["status"], ",".join(actual["booking_ids"]) or "―",
                      "一致" if matches else "要確認")
                if not matches:
                    raise ValueError("台帳と照合してください")


if __name__ == "__main__":
    asyncio.run(main())
