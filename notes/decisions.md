# Decisions

All from December 2026 unless noted.

| Decision | Why |
|---|---|
| Start with NCP-AAI, then NCP-GENL | AAI matches the goal of learning agents. About half of GENL is training and optimizing models, which agents don't need first |
| Open with a short LLM foundations section | Gives agents the LLM background they build on, and counts toward GENL later |
| Mostly reading, with frequent quizzes | The reader's preference. The quizzes are there because reading alone is weak for retention |
| Summaries instead of skipping known material | The reader wants to decide for themselves |
| Static site on GitHub Pages | Nothing to host, and no API bill |
| Deeper discussion happens in Claude Code, through `/discuss` | It gives live, open-ended depth without a backend |
| Reading and quiz status stays in the browser | Uses local storage rather than cookies. See below |
| Discussion notes go in `study/progress.md` | Everything should live in the repo, not only in Claude's memory |
| Work goes straight to `main` | Requested by the owner |
| Go deeper where the reader shows gaps or asks | The site should grow around what they need, not only the exam list |
| Labs come later | Reading and quizzes first |

## Keeping progress in Safari

Safari deletes everything a page's script has saved, cookies included, after seven days of Safari use without a visit to the site. Sites added to the Home Screen are exempt, and keep storage separate from Safari's. So the site is installable, asks for persistent storage, and offers a copy and restore backup on the Progress page. Source: https://webkit.org/tracking-prevention/

## Ideas for later

- `/ask` for a direct, sourced answer, and `/explore` to research a large topic and turn it into lessons
- Labs built around one agent that grows: retrieval, memory, guardrails, evals, tracing. Nvidia's free hosted endpoints at build.nvidia.com mean most won't need a GPU
- A scheduled run of the link checker
