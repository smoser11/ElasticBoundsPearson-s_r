# Saving publisher PDFs through University of Nottingham access (Chrome)

Used on 20 October 2026 with the Claude in Chrome extension, in Scott's own Chrome while he was
signed in to the University. These only work with a valid UoN sign-in: the University login page
must be completed by Scott himself. They do not bypass security checks; ScienceDirect's "Security
verification" page and Cambridge's institution chooser were left to Scott.

## Routes
- **LibKey (UoN library 871):** `https://libkey.io/libraries/871/<DOI>`. Its "Download PDF" link goes through the University proxy to the publisher.
- **OCLC EZproxy:** `https://nottingham.idm.oclc.org/login?url=<publisher URL>`. Proxied hosts look like `journals-sagepub-com.nottingham.idm.oclc.org`.
- **Publisher PDF paths on the proxied host:**

  | Publisher | Path |
  |---|---|
  | JSTOR | `/stable/pdf/<id>.pdf` |
  | Springer | `/content/pdf/<doi>.pdf` |
  | SAGE, UChicago (Atypon) | `/doi/pdf/<doi>` |
  | OUP | follow the page's `article-pdf` link |
  | APA journals | open in Ovid (`oce-ovid-com...`), whose PDF sits in an embedded pdf.js viewer |

## Download quirks
- **Destination folder:** Chrome's default download folder for this profile pointed at an unmounted drive, so files went to `~/Documents`.
- **One scripted download per tab:** Chrome allows only one; use a fresh tab per file.

## Snippets (run in the page with the Chrome extension's JavaScript tool)

Follow LibKey's "Download PDF" link in the same tab:
```js
const A = Array.from(document.querySelectorAll('a'));
const a = A.find(x => /download pdf/i.test(x.textContent)) || A.find(x => /article link/i.test(x.textContent));
if (a) { setTimeout(() => { location.href = a.href; }, 200); a.textContent.trim() } else 'none'
```

Save the PDF at a same-origin path (first candidate that really is a PDF):
```js
const doi = '<DOI>', name = '<ZoteroItemKey>.pdf';
const cands = [location.href, '/doi/pdf/' + doi, '/doi/pdfdirect/' + doi + '?download=true', '/content/pdf/' + doi + '.pdf'];
let out = [];
for (const c of cands) {
  try {
    const r = await fetch(c, {credentials: 'include'}); const b = await r.blob();
    const h = new TextDecoder().decode(await b.slice(0, 5).arrayBuffer());
    if (h === '%PDF-' && b.size > 20000) {
      const a = document.createElement('a'); a.href = URL.createObjectURL(b); a.download = name;
      document.body.appendChild(a); a.click(); out.push(['SAVED', b.size]); break;
    }
    out.push([c, r.status, b.size]);
  } catch (e) { out.push([c, 'err']); }
}
out
```

Ovid (APA): fetch the file behind the embedded pdf.js viewer:
```js
const f = Array.from(document.querySelectorAll('iframe')).find(x => /pdfviewer/.test(x.src));
const u = new URL(f.src, location.href); const file = new URL(u.searchParams.get('file'), u.href).href;
const r = await fetch(file, {credentials: 'omit'}); const b = await r.blob();
const a = document.createElement('a'); a.href = URL.createObjectURL(b); a.download = '<ZoteroItemKey>.pdf';
document.body.appendChild(a); a.click();
```
