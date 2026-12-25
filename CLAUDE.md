# learnml

A static study site for Nvidia's Agentic AI Professional exam (NCP-AAI), and for learning agentic AI properly. Live at https://hrsather.github.io/learnml/. It has one main reader, who owns this repo.

Read `notes/decisions.md` for why things are the way they are, and `notes/research.md` for the exam and learning research behind them.

## The reader

An engineer with graduate-level CS and data science, and years of ML platform work in vision and traditional ML. Comfortable with Linux, networking and cloud. Newer to LLM internals, agents and Nvidia's LLM tools.

So never explain gradient descent, softmax or Kubernetes basics. Do explain LLM, agent, serving and Nvidia terms the first time each lesson uses them.

## Content rules

- **Genuinely educational.** Go past what the exam asks when it builds real understanding. Mechanisms, numbers and tradeoffs, not lists of definitions.
- **Self-contained.** A lesson must make sense without opening a link. Bring findings from papers, engineering blogs and production practice into the text itself.
- **Summary first.** Every lesson opens with a summary, so the reader can decide whether to read on. Don't build anything that skips content for them.
- **Frequent quizzes.** Two questions before reading, one after each major section, three to five at the end. Test reasoning, not recall of wording. A question must be clear on one read and stand on its own, preferably as a concrete situation. Questions before the reading can't use terms the lesson hasn't introduced. Every option says why it's right or wrong.
- **Sourced.** Read the source before citing it. Look for work that disputes it, and say so if you find any. Say when evidence is weak, and when something is this site's own judgment.
- **Diagrams where they help.** Use one when a relationship is easier to see than to read. Draw them as Astro components in `src/diagrams/`, using the shared classes. They must read at phone width and have a text alternative.
- **Old and new.** When the exam names a tool that Nvidia has retired or renamed, teach both.
- **Dark theme only.**

## Before publishing

Pushing to `main` publishes the site.

1. `npm run build` runs the content checks and builds the site.
2. Render every new or changed diagram at phone width and have a separate agent review the image before it goes live.
3. Have a separate agent review new lessons for accuracy, level and self-containment.

`npm run check:links` finds dead or moved sources. Behind a proxy, run it with `NODE_USE_ENV_PROXY=1`.

## Where things are

- `src/data/concepts.yaml`: every planned lesson, in reading order
- `src/data/ncp-aai.yaml`: exam domains, weights and objectives
- `src/data/sources.yaml`: every source, with the date it was last read
- `src/content/docs/lessons/` and `src/quizzes/`: one file each per lesson
- `study/progress.md`: what the reader has discussed and what's still shaky, kept by `/discuss`

In MDX, `slot` is a reserved attribute that makes a component vanish without an error. That's why quizzes use `part`.
