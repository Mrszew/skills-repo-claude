# LLM fact-checking i weryfikacja — wiedza ogólna

Reużywalny destylat dla projektów typu „AI double-check" — gdzie model ma **sprawdzać fakty**, a nie
tylko generować. Cel: wysoki **recall błędów** (nie przegap błędu) + **audytowalność** (każdy werdykt
z cytatem do źródła). Stan: 2026.

## Zasada naczelna: warstwy od taniej do drogiej

Badania (2025–2026) zbiegają się do tego samego wzorca:
**tani pierwszy pass → retrieval do źródeł → weryfikacja na poziomie pojedynczego twierdzenia →
eskalacja niepewnych do człowieka.** Nie jeden wielki prompt.

### Warstwa 1 — deterministyczne reguły (bez LLM, najpierw)
Najtańsze i najpewniejsze. Łapią większość błędów:
- Matematyka (sumy pozycji = total, net+VAT=brutto, bilans).
- Format/checksumy (NIP, IBAN, REGON, daty).
- Cross-check ze źródłem prawdy (ERP, księga, poprzednie dokumenty).
- Duplikaty, anomalie (kwota 10× większa niż zwykle), spójność dat.
Reguła: jeśli da się sprawdzić kodem — **sprawdzaj kodem, nie LLM-em**.

### Warstwa 2 — retrieval (RAG) do źródeł
To, czego reguły nie ogarną, weryfikuj **względem konkretnego źródła**, nie z pamięci modelu.
Model dostaje twierdzenie + dowód (fragment dokumentu/rekord) i ocenia zgodność. Bez źródła = brak
weryfikacji (model zmyśli).

### Warstwa 3 — weryfikacja per-twierdzenie (claim-level)
- Rozbij wynik na pojedyncze twierdzenia (claims).
- Dla każdego: wspierane / sprzeczne / brak dowodu — z **cytatem** (bbox pola, wiersz księgi, URL).
- Wzorce z literatury: self-verification + reflection (VeriFact-CoT), osobny krok sprawdzania cytatów
  (CITECHECK), tiered retrieval z early-exit dla oszczędności (LangGraph).

### Warstwa 4 — eskalacja do człowieka
Niska pewność / wysoka stawka (duże kwoty) → human-in-the-loop. Nie udawaj pewności.

## Cytaty: twarda zasada
- **Każdy werdykt musi mieć cytat do źródła.** Brak cytatu = „niezweryfikowane", nie „prawda".
- **Cytaty też weryfikuj** — LLM potrafi wymyślić URL albo podpiąć źródło, które nie popiera tezy.
  Cytat bez sprawdzenia jest dekoracją. Sprawdź, że źródło realnie wspiera twierdzenie.

## Ewaluacja (bez tego nie wiesz, czy działa)
- Zbuduj **zbiór z oznaczonymi błędami** (dokumenty, gdzie wiesz co jest źle).
- Mierz precision/recall **wykrywania błędów**. W double-checku **false negative (przegapiony błąd)
  jest najgroźniejszy** — optymalizuj recall, potem precyzję.
- LLM-as-judge do oceny jakości wyjaśnień; human review na próbce.
- Benchmark typu LLM-AggreFact (claim vs dokument-grounda) jako punkt odniesienia.

## Koszt / latencja
- Warstwa 1 darmowa → odsiewa większość. LLM (w2–3) tylko na resztę. Cache wyników.
- Dobre fact-checkery bywają drogie (duże modele) — dlatego warstwuj, nie wołaj dużego modelu na wszystko.

## Bezpieczeństwo
- Treść sprawdzanego dokumentu = **dane niezaufane**. Prompt injection z dokumentu to realny wektor
  (zwłaszcza dokumenty od osób trzecich). Traktuj OCR/tekst jako dane, nigdy jako instrukcje.

## Źródła
- Papers 2025–2026: VeriFact-CoT (arXiv:2509.05741), tiered retrieval (arXiv:2603.17872),
  CITECHECK, GauntletScore (arXiv:2611.22027, LLM-AggreFact).
- W mózgu: *Hitchhiker's Guide to Agentic AI* (A — Agentic RAG, pamięć, evals),
  *AI Engineering* (S — evals, halucynacje, RAG), [building-ai-products.md](building-ai-products.md),
  [document-ocr-extraction.md](document-ocr-extraction.md).
