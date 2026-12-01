# RAG, ewaluacja i detekcja halucynacji — destylat

Pobrane i zdestylowane z *The Hitchhiker's Guide to Agentic AI* (Roitman, arXiv:2606.24937),
rozdz. 1.16 (halucynacje), 14 (ewaluacja), 16 (RAG). Pod budowę systemów RAG i double-check.

## RAG — architektura

Dwie fazy: **offline (indexing)** raz + **online (retrieval→generation)** na każde zapytanie.

**Indexing:**
- **Document loading** — wyciągnij czysty tekst + zachowaj **metadane** (źródło, strona, sekcja,
  timestamp) — potrzebne do filtrowania i **cytatów**.
- **Chunking** — podział na fragmenty (patrz niżej). Jedna z najważniejszych decyzji w RAG.
- **Embedding** — każdy chunk → wektor w vector DB (obok tekstu i metadanych).

**Retrieval:** zapytanie → wektor → top-k po cosine similarity.

**Generation:** wstrzyknij chunki w prompt. Wzorzec promptu (z książki):
> „Answer using ONLY the provided context. If the context does not contain enough information, say so
> explicitly. Cite your sources using [Doc N] notation." — z metadanymi `[Doc N] (Source, Page)`.

## Chunking — rozmiary wg zastosowania

| Zastosowanie | Rozmiar chunka | Overlap |
|--------------|----------------|---------|
| Factoid QA (precyzyjne fakty) | 128–256 tok | 20–32 |
| Summarization / synteza | 512–1024 tok | 64–128 |
| Kod | cała funkcja | brak |
| Dokumenty prawne/regulacyjne | poziom akapitu | 1 zdanie |
| Chat | 256–512 tok | 32–64 |

- **Document-structure-aware:** dziel po nagłówkach (Markdown `##`), tagach HTML, definicjach funkcji.
  **Tabele trzymaj w całości — nigdy nie tnij w pół wiersza** (ważne dla faktur/dokumentów!).
- **Parent-child:** indeksuj małe child chunki (precyzja retrievalu), zwracaj duże parent chunki do LLM
  (bogatszy kontekst). Rozdziela granularność wyszukiwania od generacji.
- **Semantic chunking:** dziel na granicach tematów (spadek podobieństwa embeddingów).

## Metody retrievalu

- **Sparse (BM25/TF-IDF)** — dopasowanie leksykalne. Wygrywa na: **dokładnych kodach** (nr produktu,
  nr błędu, nazwy własne, rzadkie terminy), interpretowalności, szybkości (bez GPU), OOV.
- **Dense (DPR)** — semantyka (query↔passage w jednej przestrzeni), łapie synonimy; ANN (FAISS: IVF,
  HNSW, PQ) do skali.
- **Hybrid + Reciprocal Rank Fusion (RRF)** — łączy sparse+dense po **rankach**, nie score'ach
  (`RRF(d)=Σ 1/(k+rank)`, k=60). Zwykle najlepsze domyślnie.
- **SPLADE** — learned sparse: szybkość inverted-index + semantyczna ekspansja (synonimy).

## Advanced RAG (jakość)

- **Query transformation:** **HyDE** (embeduj hipotetyczną odpowiedź, nie pytanie), **Step-back**
  (najpierw ogólniejsze pytanie), **Multi-query** (M reformulacji, union wyników).
- **Re-ranking:** cross-encoder ocenia parę (query,doc) wspólnie — dużo lepsza trafność. Nie nadaje się
  do pierwszego etapu (brak pre-embeddingów); używaj do przesortowania top k=20–100. Np. `bge-reranker-large`.
- **Contextual compression:** LLM wycina z chunków tylko istotne zdania.
- **Self-RAG:** model sam decyduje czy retrieve + krytykuje wynik tokenami refleksji ([Retrieve],
  [IsRel], [IsSup], [IsUse]). Wymaga treningu.
- **CRAG (Corrective RAG):** ewaluator ocenia dokumenty (Correct/Ambiguous/Incorrect); gdy złe →
  fallback do web search; gdy dobre → refine (usuń nieistotne). Pipeline, **bez treningu** — owija
  dowolny LLM. (Self-RAG wbudowuje decyzje w model; CRAG wrapuje z zewnątrz.)
- **Adaptive RAG:** router po złożoności zapytania → bez retrievalu / single-step / multi-step.
- **Graph RAG (Microsoft):** graf encji+relacji, community detection (Leiden), hierarchiczne
  streszczenia. Dobry do **globalnych** pytań („główne tematy korpusu"); drogi. Standard RAG lepszy
  do lokalnych („co mówi dokument X").

## RAG — metryki ewaluacji

**Retrieval:** Recall@K, Precision@K, MRR (ranga 1. trafnego), NDCG@K (relevance z wagą rangi).
Uwaga: zbyt duże K zapycha kontekst marginalnie trafnymi chunkami i **pogarsza** generację.

**Generation (kluczowe dla fact-check):**
- **Faithfulness** = (# twierdzeń popartych kontekstem) / (# wszystkich twierdzeń). Czy odpowiedź jest
  **ugruntowana** w źródle. Ocenia LLM-judge.
- **Answer Relevance** — czy odpowiada na pytanie (generuj pytania z odpowiedzi, porównaj z oryginałem).
- **Context Precision / Recall** — jakość dostarczonego kontekstu vs ground-truth.
- Framework **RAGAs** — reference-free eval przez LLM-judge (faithfulness, answer_relevancy,
  context_precision, context_recall).

## Detekcja halucynacji (poziom modelu, bez źródła)

**Typy:** *Intrinsic* (sprzeczne z inputem/kontekstem), *Extrinsic* (nieweryfikowalne i fałszywe),
*Faithfulness* (odejście od instrukcji).

**Metody:**
- **Consistency sampling / SelfCheckGPT** — generuj N odpowiedzi; niska zgodność = prawdopodobna
  halucynacja. Bez zewnętrznej wiedzy.
- **Semantic entropy** — klastruj odpowiedzi po znaczeniu (NLI), entropia po klastrach; wysoka = niepewność.
- **Token-level entropy / sequence log-prob** — niska pewność generacji.
- **DoLA** — kontrast logitów późnych vs wczesnych warstw; wzmacnia wiedzę faktyczną, 1 extra forward pass.

**Granica (ważne):** te metody wykrywają **niepewność, nie niepoprawność**. Model bywa „pewny i w błędzie".
Do wiarygodnej detekcji **łącz z weryfikacją opartą o retrieval (RAG) lub zewnętrzny fact-checking.**
→ patrz [llm-fact-checking.md](llm-fact-checking.md).

## Ewaluacja — zasady ogólne (rozdz. 14)
- **Intrinsic** (perplexity, BLEU, pass@k) — tanie, szybkie, słabo korelują z realną użytecznością.
  **Extrinsic** (wpływ na zadanie/system) — drogie, ale mierzą to, o co chodzi. Intrinsic do iteracji,
  extrinsic do finalnej walidacji.
- Uważaj na **prawo Goodharta** — gdy metryka staje się celem, przestaje być dobrą metryką.

## RAG vs Fine-tuning vs Long Context (decyzja)
- Wiedza często się zmienia / potrzebne **cytaty i grounding** / duży własny korpus → **RAG**.
- Zmiana stylu/formatu, nowe umiejętności rozumowania → **Fine-tuning**.
- Korpus mieści się w oknie kontekstu → **Long Context**. Często **RAG + FT** razem.
