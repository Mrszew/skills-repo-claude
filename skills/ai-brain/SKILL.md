---
name: ai-brain
description: Marcel's curated "second brain" of AI learning resources — books, papers, YouTube channels, podcasts and newsletters, each ranked (tier S–D) with links and distilled notes. Use when the user asks what to learn/read/watch about AI, ML, LLMs or agents, wants a source on a specific AI topic (transformers, RAG, prompt engineering, agent design, evals, fine-tuning), asks "where do I learn X", or wants to add a resource to the brain.
---

# AI Brain

Curated knowledge base of AI learning resources. Source of truth: `RESOURCES.md` (ranked catalog),
with distilled notes in `notes/`, build knowledge in `knowledge/`, and an ingest map in `INGEST.md`.

**For "how do I build an AI product / fine-tune / RAG / evals" questions, read
`knowledge/building-ai-products.md` first** — it is the decision-oriented distillation (prompt → RAG →
fine-tuning, SFT/LoRA/QLoRA/MoE, data, evals, inference, deployment), drawn from the S/A-tier sources.

Other reusable knowledge files (general, consumed by any project — the actual apps live in their own repos):
- `knowledge/document-ocr-extraction.md` — strong OCR / document data extraction (managed vs open-source
  vs VLM, when to use which, quality rules).
- `knowledge/llm-fact-checking.md` — AI double-check / verification patterns (layered checks, grounding,
  per-claim citations, evals, recall-first).

Seeded from @marina.wyss "AI Resources Ranked" tier list (2026). Tiers S (best) → D (skip/noise).

## Using the brain

1. For "what should I learn / read / watch about <AI topic>", read `RESOURCES.md`, pick resources that
   match the topic and prefer higher tiers (S > A > B > C; D is low-value, mention only as such).
2. Open the matching `notes/<slug>.md` for the distilled summary and key ideas, and use those notes
   to answer. Cite the resource (name + tier + link).
3. If a resource has only a stub note, say so and offer to deep-dive it (fetch + distill).

## Adding a resource

Edit the hub repo (installed copy is read-only): https://github.com/Mrszew/skills-repo-claude.

1. Add a row to `RESOURCES.md` (tier, type, name, link, one-line why).
2. Create `notes/<slug>.md` from `notes/_TEMPLATE.md`: what it is, who it's for, key ideas, how to access.
3. Bump `version` in `.claude-plugin/plugin.json`, commit, push.

## Rules on content

- Never pirate or host copyrighted material. Books/paid courses get metadata + key concepts +
  an official buy/borrow link, not full text.
- Free, open resources (arXiv papers, YouTube, podcasts, newsletters) can be fetched and distilled
  into notes.
- Keep notes as *distilled knowledge* (concepts, takeaways, when to use), not transcripts.
