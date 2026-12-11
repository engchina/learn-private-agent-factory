"""python 呼出例.py rest または sdk。PAF_BASE_URL は末尾が /agentFactory/v1 のHTTPS URL。"""
import argparse
import getpass
import json
import os
from urllib.parse import quote, urlsplit
from urllib.request import Request, urlopen

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mode", choices=["rest", "sdk"])
    mode = parser.parse_args().mode
    base = os.environ["PAF_BASE_URL"].rstrip("/")
    if urlsplit(base).scheme != "https" or not base.endswith("/agentFactory/v1"):
        parser.error("PAF_BASE_URL に研修用HTTPS APIのURLを指定してください。")
    agent_id = os.environ["PAF_AGENT_ID"]
    question = "注文R101を2026年12月12日まで延長できますか。追加料金と根拠も教えてください。"
    if mode == "rest":
        token = os.environ.get("PAF_AGENT_KEY") or getpass.getpass("対象Agentの統合キー: ")
        url = f"{base}/integrations/agents/{quote(agent_id, safe='')}/run"
        body = json.dumps({"message": question}).encode()
        req = Request(url, data=body, headers={"Authorization": f"Bearer {token}", "Content-Type": "application/json"})
        with urlopen(req, timeout=180) as result:
            print(result.read().decode())
    else:
        import agentFactory
        from agentFactory import agents, auth
        config = agentFactory.Configuration(host=base, username=input("PAFユーザー: "), password=getpass.getpass())
        auth.login(config)
        print(agents.AgentBuilder(config).run(agent_id=agent_id, message=question).message)

if __name__ == "__main__":
    main()
