# Corpus manifest — surowe źródła (pobierane lokalnie)

`pull_corpus.sh` ściąga to wszystko do `corpus/` (gitignored — NIE trafia do publicznego repo,
prawo autorskie + rozmiar). Repo trzyma destylaty w `knowledge/` i `notes/`; tu jest przepis na
pełny surowy materiał, który każdy projekt może odtworzyć i sobie przefiltrować.

| ID | Źródło | Typ | Legalne pobranie | Cel |
|----|--------|-----|------------------|-----|
| hitchhikers | arXiv:2606.24937 | PDF→txt | pobranie z arxiv ✓ | pełny tekst (RAG, evals, agenci, pamięć, fine-tuning) |
| raschka-code | github.com/rasbt/LLMs-from-scratch | repo | clone ✓ | darmowy kod książki Build-a-LLM |
| 3blue1brown-nn | YouTube @3blue1brown (seria Neural networks) | transkrypty | napisy ✓ | intuicja transformerów |
| ai-engineer | YouTube @aiDotEngineer | transkrypty | napisy ✓ | talki o wdrożeniach LLM |
| dwarkesh | YouTube @DwarkeshPatel | transkrypty | napisy ✓ | wywiady frontier AI |
| latent-space | YouTube @LatentSpacePod | transkrypty | napisy ✓ | AI engineering |
| cognitive-rev | YouTube @CognitiveRevolutionPodcast | transkrypty | napisy ✓ | wpływ AI |

Płatne książki (AI Engineering, SE for Data Scientists, Prompt Engineering for LLMs) — **nie pobieramy**
pełnych tekstów (piractwo). Zostają metadane + destylaty w `notes/`.

## Uwaga: YouTube rate-limituje
Pobieraj partiami. Skrypt ma `--sleep`. Transkrypty całych kanałów to setki plików — leci długo.
