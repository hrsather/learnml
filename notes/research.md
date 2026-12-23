# Research

Checked on 23 December 2026. Prices and exam details change, so check again before booking.

## NCP-AAI

- 60 to 70 questions, 120 minutes, $200, online with a remote proctor, valid for two years.
- The exam page doesn't state a pass mark. Figures of 70% or 75% on third-party sites are unconfirmed.
- Nvidia suggests one to two years in AI/ML roles plus production agent work. Its study guide says two to three.
- The exam page and the study guide disagree on Deployment and Scaling: 13% and 5%. The guide's weights add up to 92%, and the page's to 100%, so the page is probably right.
- The page showed "Coming soon" by the register button, while the exam store listed it for sale. Booking dates weren't checked.
- No trustworthy first-hand exam reports turned up. One forum post says safety and oversight questions test judgment about governance rather than technical detail, but its author was promoting a practice test.
- Don't use exam dumps.

Sources: [exam page](https://www.nvidia.com/en-us/learn/certification/agentic-ai-professional/), [study guide](https://dam-cdn.nvd.orangelogic.com/AssetLink/64tei188l3tt132l265u1ipjoexdl1p5.pdf), [store](https://www.certiverse.com/#/store/nvidia), [forum post](https://forums.developer.nvidia.com/t/ncp-aai/361111)

### Outdated parts of the blueprint

- Objective 7.3 names the NeMo Agent Toolkit, earlier called Agent Intelligence Toolkit and AIQ. It has reached end of life. Its reported replacements are NeMo Relay (observability and governance), NeMo Helix (evaluation and optimization) and NeMo Fabric (running agents).
- Several of the study guide's 88 links now land on archived or generic pages, and at least two are dead.
- The guide lists arXiv 2310.10501 as "Large Language Models Are in Context Learners". It's actually the NeMo Guardrails paper.

### Recommended courses

Five Nvidia courses, about 31 hours and $390 in total. Building Agentic AI Applications With LLMs ($90, 8 hours) is the one to start with, since the guide recommends it for six of the ten domains.

## Other Nvidia exams

| Exam | Focus | Price | Notes |
|---|---|---|---|
| NCP-GENL | LLM training, optimization, deployment | $200 | Next after AAI. Model optimization 17%, GPU acceleration 14%, prompting 13%, fine-tuning 13% |
| NCP-ADS | GPU-accelerated data science | $200 | Probably little new here for this reader |
| NCP-AIO | AI cluster operations | $500 | 30 questions plus three live labs on Slurm, Kubernetes and Base Command Manager, each half the score |
| NCP-AII | GPU servers and clusters | $400 | Hardware-heavy |
| NCP-AIN | InfiniBand and Spectrum-X | $500 | For network engineers. Includes a lab |
| NCP-OUSD, NCP-ARI | 3D pipelines, racking and cabling | $200, $400 | Off topic |
| Associate exams | Foundations | $125 | Too basic to be worth it here |

## How people learn

- **Practice testing and spaced practice** were the only two of ten study techniques rated high in a 2013 review. Rereading and highlighting rated low. [Dunlosky](https://www.aft.org/ae/fall2013/dunlosky)
- **Trying questions before reading** often helps, even when the guesses are wrong. [Review](https://link.springer.com/doi/10.1007/s10648-023-09814-5)
- **Unrestricted AI help can backfire.** In a high school math trial, students who practiced with plain GPT-4 did 17% worse on the later exam. A version that gave hints avoided the harm, but didn't raise scores. That's why `/discuss` gives hints first. [Bastani et al.](https://pmc.ncbi.nlm.nih.gov/articles/PMC12232635/)
- **Recalling something correctly in about three spaced sessions** works well. The benefit reportedly disappears when students choose for themselves when to stop reviewing. [Review](https://journals.sagepub.com/doi/full/10.1177/09637214221100484)
- **Generated quiz questions are often flawed.** In one study, 22% had factual or conceptual errors. That's why every question needs a source and a separate review. [Study](https://journals.physiology.org/doi/full/10.1152/advan.00106.2024), read only as a search extract
