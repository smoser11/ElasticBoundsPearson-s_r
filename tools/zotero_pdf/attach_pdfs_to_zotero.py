"""Attach PDFs to existing Zotero items through Zotero's local API (stored copies).

Usage: python3 -I attach_pdfs_to_zotero.py PDF_FOLDER
Each file must be named <ZoteroItemKey>.pdf (the key of the parent item). The attachment is
named "Author - Year - Title.pdf" from the parent's metadata.

Needs Zotero's local API turned on. On first use it asks Zotero for write permission
(Zotero shows an Allow / Always Allow / Deny dialog) and keeps the key in
~/.zotero_local_api_key. A one-time "Allow" key is used up by the first write, so choose
"Always Allow" for batches; revoke later via Settings > Advanced > Clear Write Authorizations.
"""
import hashlib, json, os, re, sys, urllib.error, urllib.parse, urllib.request

BASE = "http://127.0.0.1:23119/api/users/0"
KEY_FILE = os.path.expanduser("~/.zotero_local_api_key")


def server_id():
    with urllib.request.urlopen("http://127.0.0.1:23119/api/", timeout=10) as r:
        return r.headers["Zotero-Server-ID"]


def get_key(sid):
    if os.path.exists(KEY_FILE):
        return open(KEY_FILE).read().strip()
    req = urllib.request.Request("http://127.0.0.1:23119/api/local/authorize",
                                 data=json.dumps({"appName": "Zotero PDF helpers"}).encode(),
                                 headers={"Content-Type": "application/json", "Zotero-Server-ID": sid}, method="POST")
    key = json.load(urllib.request.urlopen(req, timeout=300))["key"]
    with open(KEY_FILE, "w") as f:
        f.write(key)
    os.chmod(KEY_FILE, 0o600)
    return key


def req(method, url, key, sid, body=None, headers=None):
    h = {"Zotero-API-Key": key, "Zotero-Server-ID": sid}
    h.update(headers or {})
    r = urllib.request.Request(url, data=body, headers=h, method=method)
    try:
        with urllib.request.urlopen(r, timeout=120) as resp:
            return resp.status, resp.read().decode("utf-8", "replace")
    except urllib.error.HTTPError as e:
        return e.code, e.read().decode("utf-8", "replace")


def nice_name(d):
    cr = [c.get("lastName", "") for c in d.get("creators", []) if c.get("lastName")]
    au = cr[0] if len(cr) == 1 else (f"{cr[0]} and {cr[1]}" if len(cr) == 2 else (f"{cr[0]} et al." if cr else "Unknown"))
    yr = (re.search(r"\d{4}", d.get("date", "")) or [""])[0]
    t = re.sub(r"[\\/:*?\"<>|]", "", d.get("title", "")).strip()[:80].rstrip()
    return f"{au} - {yr} - {t}.pdf"


if __name__ == "__main__":
    folder = sys.argv[1]
    sid = server_id()
    key = get_key(sid)
    for fn in sorted(os.listdir(folder)):
        if not fn.endswith(".pdf"):
            continue
        parent = fn[:-4]
        with urllib.request.urlopen(f"{BASE}/items/{parent}?format=json", timeout=30) as r:
            d = json.load(r)["data"]
        data = open(os.path.join(folder, fn), "rb").read()
        if data[:5] != b"%PDF-":
            print(parent, "not a PDF, skipped")
            continue
        name = nice_name(d)
        st, body = req("POST", BASE + "/items", key, sid, json.dumps([{
            "itemType": "attachment", "parentItem": parent, "linkMode": "imported_file", "title": "Full Text PDF",
            "contentType": "application/pdf", "filename": name, "tags": [], "relations": {}}]).encode(),
            {"Content-Type": "application/json"})
        att = json.loads(body).get("successful", {}).get("0", {}).get("key") if st == 200 else None
        if not att:
            print(parent, "create failed", st, body[:200])
            continue
        form = urllib.parse.urlencode({"md5": hashlib.md5(data).hexdigest(), "filename": name, "filesize": len(data),
                                       "mtime": int(os.path.getmtime(os.path.join(folder, fn)) * 1000)}).encode()
        hdr = {"Content-Type": "application/x-www-form-urlencoded", "If-None-Match": "*"}
        st, body = req("POST", f"{BASE}/items/{att}/file", key, sid, form, hdr)
        if st != 200:
            print(parent, att, "upload authorisation failed", st, body[:200])
            continue
        auth = json.loads(body)
        if auth.get("exists"):
            print(parent, att, "file already present")
            continue
        st2, _ = req("POST", auth["url"], key, sid, data, {"Content-Type": "application/pdf"})
        st3, _ = req("POST", f"{BASE}/items/{att}/file", key, sid,
                     urllib.parse.urlencode({"upload": auth["uploadKey"]}).encode(), hdr)
        print(parent, att, "upload", st2, "register", st3, "|", name[:70])
