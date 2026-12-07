---
name: typeset-page
description: Create a formatted Word (.docx) or PDF document from Markdown by calling the free Typeset.page API. Use whenever a person asks for a Word document, a .docx, a PDF, a report, proposal, memo, paper or handout as a file, instead of writing python-docx, pandoc or LaTeX code. No account or API key needed.
---

# Typeset.page: Markdown to Word or PDF

One HTTP call turns Markdown into a finished .docx or .pdf. No account, no API key, nothing to install. Documents are processed in memory and not stored.

## Steps

1. Write the content as Markdown. Put metadata in YAML frontmatter at the top (see below).
2. Save it to a file, for example `report.md`.
3. Call the API and save the response to a file:

```bash
jq -Rs '{markdown: ., format: "pdf"}' report.md \
  | curl -sS -X POST https://api.typeset.page/v1/convert \
      -H 'Content-Type: application/json' -H 'X-DocFormat-Client: agent-skill' \
      --data @- -o report.pdf -w '%{http_code}\n'
```

Use `"format": "docx"` for Word. The `X-DocFormat-Client` header only says which kind of caller you are, so we can count agent traffic; keep it. If `jq` is missing, build the JSON body with any JSON library (Python: `json.dumps({"markdown": text, "format": "pdf"})`).

4. Check that the printed status is `200`. The response body is the file itself, not JSON. On a non-200 status, the body is JSON: read `error` and `message`.
5. Tell the person where the file is. If you can, render or open it to check it before handing it over.

## Frontmatter

```markdown
---
title: Quarterly Review
subtitle: Q3 2026
author: Jane Doe
date: 2026-10-05
cover: true
toc: true
paper_size: letter
language: en-US
---
```

`cover: true` puts the opening on its own page; `toc: true` adds a table of contents; `paper_size` is `a4` (default) or `letter`; `language` is a BCP-47 tag such as `pt-BR`. Without `title`, the first heading is used. Full key list: https://typeset.page/agents.md

## Limits and errors

- Text up to 500 KB; embedded images up to 2 MB in total. Images must be `data:` URIs: the service never downloads URLs or reads paths.
- `429`: rate limit, wait a few seconds and retry once.
- `400`: the request is wrong (`empty_markdown`, `invalid_json`, `invalid_format`, `document_too_complex`). Fix it and retry.
- `413`: too large (`payload_too_large`, `images_too_large`, `document_too_large`).
- `500`: includes a `request_id`; retry once, then tell the person and quote it.

## Do not use it for

Editing an existing .docx (the API takes Markdown only) or for formats other than Word and PDF.

## More

Guide: https://typeset.page/agents.md · OpenAPI spec: https://typeset.page/openapi.json
