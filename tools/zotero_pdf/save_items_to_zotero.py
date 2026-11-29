"""Save Zotero item records (from doi_to_zotero_items.py) through the Zotero connector,
file them in a collection, and tag them.

Usage: python3 -I save_items_to_zotero.py ITEMS.json COLLECTION_TARGET [TAG]
  COLLECTION_TARGET is the connector target id, e.g. C56 for #Cees.
Zotero desktop must be running. The connector does not check for duplicates.
"""
import json, sys, uuid, urllib.request

H = {"Content-Type": "application/json", "X-Zotero-Connector-API-Version": "3"}


def post(path, body):
    req = urllib.request.Request("http://127.0.0.1:23119/connector/" + path,
                                 data=json.dumps(body).encode(), headers=H, method="POST")
    with urllib.request.urlopen(req, timeout=60) as r:
        return r.status


if __name__ == "__main__":
    items = json.load(open(sys.argv[1]))
    target = sys.argv[2]
    tag = sys.argv[3] if len(sys.argv) > 3 else ""
    for it in items:
        it.setdefault("id", uuid.uuid4().hex[:8])
    sid = uuid.uuid4().hex
    print("saveItems:", post("saveItems", {"items": items, "uri": "https://doi.org/", "sessionID": sid}))
    print("updateSession:", post("updateSession", {"sessionID": sid, "target": target, "tags": tag}))
