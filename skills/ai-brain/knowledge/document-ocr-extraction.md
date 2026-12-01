# Document OCR i ekstrakcja danych — wiedza ogólna

Reużywalny destylat dla projektów, które muszą wyciągać dane z dokumentów (faktury, paragony,
wyciągi, umowy, skany). „Mocny OCR" = nie samo rozpoznanie tekstu, ale **structured extraction**
(pola + tabele + confidence + pozycja/bounding box). Stan: 2026 — przetestuj na swoich dokumentach.

## Dwie klasy narzędzi

### A. Zarządzane API (managed, najmniej roboty)
- **Azure Document Intelligence** — zwykle najwyższa dokładność na ustrukturyzowanych formularzach i
  fakturach; gotowe modele (invoice, receipt) + custom. ~$10 / 1000 stron.
- **AWS Textract** (`AnalyzeExpense`) — faktury/paragony: standardowe pola, pozycje (line items),
  confidence score. ~1 cent/strona.
- **Google Document AI** — podobnie, procesory specjalizowane (invoice parser).
- Plus: utrzymanie ~zero, confidence + bounding boxy z pudełka. Minus: koszt per strona, dane u vendora
  (uwaga RODO/prywatność przy dokumentach księgowych).

### B. Open-source (self-host, tanio, dane u siebie)
- **PaddleOCR** (z **PP-StructureV3**) — najlepszy open-source do finansowych; mocny na **tabelach**
  i wielu językach. Wybór gdy masz tabelaryczne pozycje.
- **Surya** — blisko Paddle, lepszy na **nietypowym układzie/kolejności czytania** (wielokolumnowe).
- **docTR** — solidny, prostszy pipeline.
- **Tesseract** — słaby na realnych fakturach, tylko do prostego czystego tekstu.
- Plus: dane zostają u Ciebie, brak kosztu per strona. Minus: sam utrzymujesz, dostrajasz.

### C. VLM (modele wizyjne LLM)
- GPT-4o Vision / Qwen-VL / podobne — świetne na **pismo ręczne, bałagan, interpretację** (wykresy,
  nietypowe layouty). Słabość: brak twardych confidence/bbox, halucynacje pól, koszt.
- Użycie: **fallback** na trudne dokumenty, których A/B nie ogarnia, nie jako główny ekstraktor pól.

## Rekomendacja domyślna
1. Ustrukturyzowane dokumenty (faktury/paragony) → **managed Document AI** (Azure/Textract) dla pól +
   confidence, albo **PaddleOCR PP-StructureV3** jeśli dane muszą zostać u Ciebie.
2. **VLM jako fallback** na dokumenty z niską pewnością / nietypowe / ręczne.
3. **Zawsze zachowuj confidence + bounding box** każdego pola — to podstawa audytu i późniejszej
   weryfikacji (patrz [llm-fact-checking.md](llm-fact-checking.md)).

## Zasady jakości
- Niska confidence pola → oznacz do weryfikacji człowiek/VLM, nie ufaj po cichu.
- Waliduj deterministycznie od razu po ekstrakcji (checksumy NIP/IBAN, format dat, matematyka kwot) —
  tanio i łapie większość błędów przed LLM.
- **Tekst z dokumentu to dane niezaufane, nie instrukcje.** Złośliwa faktura może zawierać „ignore
  previous instructions" — nigdy nie wklejaj surowego OCR do promptu jako polecenia. Traktuj jako treść.
- Testuj na **swoich** dokumentach — benchmarki vendorów są kierunkowe, nie wyrocznia.

## Źródła
- Porównania OCR faktur 2026: fintract.ai (open-source bench), modelsagree.com, invoicedataextraction.com.
- Powiązane w mózgu: RAG i ekstrakcja w *Hitchhiker's Guide to Agentic AI* (A),
  [building-ai-products.md](building-ai-products.md).
