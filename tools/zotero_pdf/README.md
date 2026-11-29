# Zotero and PDF helpers

Small utilities used on 20 October 2026 (Claude session) to add the novelty-memo references to the
**#Cees** Zotero collection and attach full-text PDFs. They talk to the Zotero desktop app on this
computer (`http://127.0.0.1:23119`), so Zotero must be running. Nothing is sent anywhere else except
DOI look-ups at doi.org.

| File | What it does |
|---|---|
| `doi_to_zotero_items.py` | Looks up DOIs at doi.org (CSL-JSON) and writes Zotero item records to a JSON file. |
| `save_items_to_zotero.py` | Saves those records through Zotero's connector (as the browser "Save to Zotero" button does), files them in a collection, and adds a tag. |
| `attach_pdfs_to_zotero.py` | Attaches PDFs named `<ZoteroItemKey>.pdf` to the matching items through Zotero's local API, as stored copies. |
| `chrome_pdf_snippets.md` | The JavaScript used in Chrome (University of Nottingham access via NUsearch/LibKey) to save publisher PDFs. |

## Setup notes
- **Collection:** #Cees is collection ID 56, connector target `C56`.
- **Writing needs the local API:** turn on Zotero → Settings → Advanced → "Allow other applications on this computer to communicate with Zotero".
- **Write permission:** the first write asks Zotero for permission, and Zotero shows an Allow / Always Allow / Deny dialog. Revoke stored permission with "Clear Write Authorizations" in the same settings pane.
- **Duplicates:** check before adding. The local API search (`/api/users/0/items?q=...`) does this, or read `~/Zotero/zotero.sqlite` with `sqlite3 "file:...?immutable=1"`.

## Typical use
```bash
python3 -I tools/zotero_pdf/doi_to_zotero_items.py items.json 10.1037/0033-2909.105.3.467
python3 -I tools/zotero_pdf/save_items_to_zotero.py items.json C56 "ElasticBounds-FA-2026-10"
python3 -I tools/zotero_pdf/attach_pdfs_to_zotero.py path/to/pdf_folder
```
`attach_pdfs_to_zotero.py` keeps its local-API key in `~/.zotero_local_api_key` (outside the repo).
