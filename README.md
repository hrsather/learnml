# learnml

Reading and quizzes for Nvidia's Agentic AI Professional exam (NCP-AAI), published as a static site.

```sh
npm install
npm run dev          # local site
npm run build        # content checks, then the site
npm run check:links  # find dead or moved sources
```

## Adding a lesson

1. Pick an id from `src/data/concepts.yaml`.
2. Write `src/content/docs/lessons/<id>.mdx` and `src/quizzes/<id>.yaml`. Use `agent-memory` as the model.
3. Add any new sources to `src/data/sources.yaml`, with the date you read them.

Every lesson opens with a summary, and every question cites a source. `npm run check` enforces both.

## Discussing a topic

Run `/discuss <topic>` in Claude Code. Claude keeps notes from these talks in `study/progress.md`. The site saves reading and quiz history in your browser, and its Progress page can copy that into a chat.

## Background

- `CLAUDE.md`: who the site is for, and the rules for content
- `notes/decisions.md`: what was decided and why
- `notes/research.md`: exam details, other Nvidia exams, and how people learn
