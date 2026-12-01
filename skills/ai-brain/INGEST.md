# Co da się zaciągnąć do mózgu (z tier-listy)

Legalnie można pobierać: napisy/transkrypty YouTube, darmowe PDF (arXiv), darmowy kod (GitHub),
RSS/strony podcastów i newsletterów. **Nie wolno**: pełnych tekstów płatnych książek (tylko metadane
+ streszczenia + legalny link). Skrypt: `scripts/fetch_transcript.sh`.

| Zasób | Tier | Typ | Co da się zaciągnąć | Jak | Legalne? |
|-------|------|-----|---------------------|-----|----------|
| 3Blue1Brown | S | YouTube | **Pełne transkrypty** wszystkich wideo (seria NN testowana ✓) | `fetch_transcript.sh --playlist <kanał>` | ✅ napisy |
| The Pragmatic Engineer | S | Newsletter | Darmowe posty + tytuły/opisy; część płatna tylko metadane | web / RSS | ✅ darmowe / ⚠️ płatne za paywallem |
| AI Engineering (Huyen) | S | Książka | **Tylko metadane + spis treści + darmowe posty autora** (huyenchip.com) | web | ❌ pełny tekst (płatna) |
| Build a LLM from Scratch (Raschka) | A | Książka+kod | Metadane + **cały kod za darmo** (repo rasbt/LLMs-from-scratch) | git clone | ✅ kod / ❌ tekst książki |
| Hitchhiker's Guide to Agentic AI | A | Paper | **Cały PDF** (book-length) | pobrać z arxiv.org/pdf/2606.24937 | ✅ darmowe (arXiv) |
| Dwarkesh Podcast | A | Podcast/YT | **Pełne transkrypty** (oficjalne na stronie + z YT) | strona / `fetch_transcript.sh` | ✅ |
| Software Eng. for Data Scientists | B | Książka | Tylko metadane + spis treści | web | ❌ pełny tekst (płatna) |
| Latent Space | B | Podcast+newsletter | **Transkrypty + darmowe posty** | strona / `fetch_transcript.sh` | ✅ |
| AI Engineer (channel) | B | YouTube | **Pełne transkrypty** talków | `fetch_transcript.sh --playlist` | ✅ |
| Prompt Engineering for LLMs | C | Książka | Tylko metadane + spis treści | web | ❌ pełny tekst (płatna) |
| Practical AI | C | Podcast | Transkrypty (Changelog publikuje) + z YT | strona / `fetch_transcript.sh` | ✅ |
| The Cognitive Revolution | C | Podcast/YT | **Transkrypty** | `fetch_transcript.sh` | ✅ |
| D-tier (Hype AI, AI News) | D | — | nic (pomijamy, szum) | — | — |

## Podsumowanie
- **Pełna treść do mózgu (za darmo):** 3Blue1Brown, Dwarkesh, Latent Space, AI Engineer, Practical AI,
  Cognitive Revolution (transkrypty) + Hitchhiker's Guide (PDF) + kod Raschki.
- **Tylko metadane + streszczenia:** 4 płatne książki (AI Engineering, Build-LLM*, SE for DS,
  Prompt Engineering) — *kod* Build-LLM jest darmowy, sam tekst nie.
- **Newslettery:** darmowe wpisy tak, treść za paywallem nie.

## Jak zaciągać (hurtowo)
```bash
# cały kanał YouTube → transkrypty (uwaga: YouTube rate-limituje, rób partiami)
./scripts/fetch_transcript.sh --playlist "https://www.youtube.com/@3blue1brown" ./transcripts

# paper (PDF)
curl -L -o hitchhikers.pdf https://arxiv.org/pdf/2606.24937

# darmowy kod książki Raschki
git clone https://github.com/rasbt/LLMs-from-scratch
```
Potem: transkrypt/PDF → destylat do `notes/` lub `knowledge/` (nie wrzucamy surowych transkryptów do repo —
trzymamy wnioski; surowe pliki zostają lokalnie / w `.gitignore`).
