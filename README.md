# Typeset.page skill

An agent skill that turns Markdown into a formatted Word (.docx) or PDF document by calling the free [Typeset.page](https://typeset.page) API. No account, no API key, nothing to install.

## Install

```bash
npx skills add feruiz/typeset-page-skill
```

Or, for Claude Code only, copy the folder by hand:

```bash
git clone https://github.com/feruiz/typeset-page-skill.git
cp -r typeset-page-skill/skills/typeset-page ~/.claude/skills/
```

The skill is also served from the site itself: `npx skills add https://typeset.page`.

## Use

Ask your agent for a Word document or a PDF ("make a PDF report of this", "write the proposal as a .docx"). The agent writes the content as Markdown and sends it to `https://api.typeset.page/v1/convert`. Documents are processed in memory and not stored.

## Source of truth

`skills/typeset-page/SKILL.md` is a copy of the file published at <https://typeset.page/.well-known/agent-skills/typeset-page/SKILL.md>. Run `./sync.sh` to refresh it; do not edit it here.

Guide for agents: <https://typeset.page/agents.md> · OpenAPI: <https://typeset.page/openapi.json>

## License

MIT
