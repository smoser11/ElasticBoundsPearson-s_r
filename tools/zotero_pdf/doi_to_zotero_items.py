"""Look up DOIs at doi.org and write Zotero item records (journal articles) to a JSON file.

Usage: python3 -I doi_to_zotero_items.py OUT.json DOI [DOI ...]
Dates use the print issue when available (published-print), else the issue date.
"""
import json, re, sys, uuid, urllib.request


def date_of(c):
    for k in ("published-print", "journal-issue", "issued", "published-online"):
        v = c.get(k)
        if isinstance(v, dict) and v.get("date-parts") and v["date-parts"][0] and v["date-parts"][0][0]:
            return "-".join(str(x).zfill(2) if i else str(x) for i, x in enumerate(v["date-parts"][0]))
    return ""


def clean(s):
    return re.sub(r"<[^>]+>", "", s or "").strip()


def item_from_doi(doi):
    req = urllib.request.Request("https://doi.org/" + doi,
                                 headers={"Accept": "application/vnd.citationstyles.csl+json",
                                          "User-Agent": "zotero-pdf-helpers/0.1"})
    c = json.load(urllib.request.urlopen(req, timeout=30))
    return {"itemType": "journalArticle", "title": clean(c.get("title")),
            "creators": [{"firstName": a.get("given", ""), "lastName": a.get("family", ""), "creatorType": "author"}
                         for a in c.get("author", [])],
            "publicationTitle": clean(c.get("container-title")), "volume": str(c.get("volume", "") or ""),
            "issue": str(c.get("issue", "") or ""), "pages": str(c.get("page", "") or ""), "date": date_of(c),
            "DOI": c.get("DOI", ""), "url": c.get("URL", ""), "ISSN": (c.get("ISSN") or [""])[0],
            "abstractNote": clean(c.get("abstract")), "journalAbbreviation": clean(c.get("container-title-short")),
            "attachments": [], "tags": [], "notes": [], "id": uuid.uuid4().hex[:8]}


if __name__ == "__main__":
    out, dois = sys.argv[1], sys.argv[2:]
    items = [item_from_doi(d) for d in dois]
    json.dump(items, open(out, "w"), indent=1, ensure_ascii=False)
    for it in items:
        au = ", ".join(c["lastName"] for c in it["creators"])
        print(f'{it["date"]:<10} | {au[:40]:<40} | {it["title"][:60]} | {it["publicationTitle"][:30]} '
              f'{it["volume"]}({it["issue"]}) {it["pages"]}')
