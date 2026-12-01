# Budowa produktów AI — praktyczny destylat

Wiedza zebrana pod budowanie apek na LLM. Źródła: *AI Engineering* (Chip Huyen, tier S),
*The Hitchhiker's Guide to Agentic AI* (arXiv:2606.24937, A), *Build a LLM from Scratch* (Raschka, A).
To destylat decyzyjny — „co wybrać i kiedy", nie wykład.

## 0. Pierwsza decyzja: prompt → RAG → fine-tuning (w tej kolejności)

Zaczynaj od najtańszego. Wspinaj się tylko gdy niżej nie wystarcza.

| Problem | Rozwiązanie |
|---------|-------------|
| Model nie robi tego, co chcę, formatem/stylem | **Prompting** (instrukcja, few-shot, structured output) |
| Modelowi brakuje **wiedzy/faktów** (twoje dane, świeże dane) | **RAG** (retrieval + kontekst) |
| Model zna fakty, ale brakuje **zachowania/umiejętności/stylu** powtarzalnie | **Fine-tuning** |
| Zadanie wymaga **akcji, narzędzi, wielu kroków** | **Agent** (tool calling + pętla) |

Zasada: **RAG na wiedzę, fine-tuning na zachowanie.** Większość realnych apek = prompt + RAG;
fine-tuning dopiero gdy masz dane i wyraźną potrzebę.

## 1. Prompting (warstwa najtańsza)
- Jasna instrukcja + kontekst; **few-shot** (przykłady) gdy liczy się format.
- **Structured output** (JSON/schema) do integracji z kodem.
- Rozbijaj złożone zadania na kroki; narzędzia zamiast „zgadnij".
- Iteruj na zbiorze testowym, nie na pojedynczym przykładzie. Patrz: evals (sekcja 4).

## 2. RAG (gdy brakuje wiedzy)
- Pipeline: **chunking** dokumentów → **embeddingi** → **vector store** → retrieval top-k → wstrzyknięcie
  do promptu → generacja.
- Jakość retrievalu > jakość modelu. Dbaj o: rozmiar chunków, overlap, metadane, reranking.
- **Agentic RAG** — model sam decyduje co i kiedy dociągnąć (wielokrotny retrieval, narzędzia).
- Pamięć agenta: in-context (okno), zewnętrzna (vector/db), epizodyczna, semantyczna.

## 3. Fine-tuning (gdy trzeba zachowania/umiejętności)

Kiedy warto: powtarzalny format/styl/ton, wąska domena, redukcja kosztu promptu, latencja.
Kiedy NIE: brakuje danych; potrzebujesz świeżych faktów (to RAG); starczył prompt.

**Metody (od lekkiej do ciężkiej):**
- **SFT (Supervised Fine-Tuning)** — uczysz na parach (wejście → pożądane wyjście). Baza instruct-tuningu.
- **LoRA** — zamiast aktualizować wszystkie wagi, uczysz małe macierze adapterów. Tanio, szybko,
  wystarcza w większości przypadków. Oryginalny model zamrożony.
- **QLoRA** — LoRA na modelu skwantyzowanym (np. 4-bit). Fine-tuning dużego modelu na jednym GPU.
- **MoE (Mixture of Experts)** — architektura, nie metoda tuningu: wiele „ekspertów", router aktywuje
  część na token → większa pojemność przy niższym koszcie inferencji.
- **Preferencje (RLHF / DPO)** — dostrajanie do ocen ludzi (co lepsze). Cięższe; zwykle później.

**Dane to 80% roboty:** jakość > ilość. Spójne, czyste pary; usuwaj szum; trzymaj zbiór ewaluacyjny
osobno. Zły dataset = zły model, niezależnie od metody.

## 4. Ewaluacja (bez tego budujesz na ślepo)
- Nie ma jednej „prawdy" → potrzebujesz **zbioru ewaluacyjnego** i metryk pod zadanie.
- Metody: dokładność na zadaniach z odpowiedzią; **LLM-as-judge** dla otwartych; human review na próbce.
- Eval od początku, nie na końcu. Mierz regresję przy każdej zmianie promptu/modelu.
- Dla agentów: ewaluacja całych **trajektorii** (czy kroki/narzędzia prowadzą do celu), nie tylko końcówki.

## 5. Inference i koszty (produkcja)
- Dźwignie: **latencja**, **koszt/token**, **throughput**. Zwykle trzeba wybrać kompromis.
- Techniki: kwantyzacja, kompresja/distylacja modelu, batching, caching (promptów/odpowiedzi),
  krótszy kontekst, mniejszy model gdzie wystarcza.
- Streaming odpowiedzi dla UX; mniejszy model na proste ścieżki, duży tylko gdy trzeba (routing).

## 6. Deployment i utrzymanie
- Monitoring jakości + **dryf** (świat się zmienia, dane też). Loguj wejścia/wyjścia (z prywatnością).
- Feedback loop: zbieraj realne przypadki → zasilają evals i ewentualny fine-tuning.
- Guardrails: walidacja wejścia/wyjścia, limity, obrona przed prompt injection (zwłaszcza w agentach/RAG).

## Ścieżka nauki (z mózgu)
1. **3Blue1Brown** (S) — intuicja: jak działa transformer. [../notes/3blue1brown.md](../notes/3blue1brown.md)
2. **AI Engineering** (S) — warstwa produktowa end-to-end. [../notes/ai-engineering.md](../notes/ai-engineering.md)
3. **Hitchhiker's Guide to Agentic AI** (A) — agenci, RAG, pamięć, fine-tuning, deployment (darmowy PDF).
   [../notes/hitchhikers-agentic-ai.md](../notes/hitchhikers-agentic-ai.md)
4. **Build a LLM from Scratch** (A) — gdy chcesz zrozumieć od środka (kod darmowy).
   [../notes/build-llm-from-scratch.md](../notes/build-llm-from-scratch.md)
