# 3Blue1Brown — Grant Sanderson

- **Typ:** YouTube
- **Tier:** S
- **Link:** https://www.youtube.com/@3blue1brown
- **Status notatki:** destylat (z transkryptu „Transformers, the tech behind LLMs", rozdz. 5)
- **Dodano:** 2026-12-01

## Do czego / dla kogo

Wizualna intuicja matematyki (algebra liniowa, analiza, prawdopodobieństwo) i deep learningu.
Seria „Neural networks" (rozdz. 1–8) to najlepsze wizualne wprowadzenie do tego, jak działają sieci
neuronowe i transformery. Dla każdego, kto chce *zrozumieć* mechanizm, nie tylko używać API.

## Kluczowe idee (z rozdziału o transformerach)

- **GPT = Generative Pretrained Transformer.** Pretrained = nauczony na ogromnych danych; można
  dalej fine-tunować. Transformer = architektura sieci, rdzeń obecnego boomu AI (Google, 2017,
  „Attention is all you need", pierwotnie do tłumaczenia).
- **Przepływ danych w transformerze:**
  1. **Tokenizacja** — tekst dzielony na tokeny (słowa/fragmenty).
  2. **Embedding** — każdy token → wektor. Kierunki w przestrzeni wektorów kodują znaczenie
     (słynne: `king - man + woman ≈ queen`); bliskość = podobieństwo znaczeń.
  3. **Attention** — bloki uwagi pozwalają wektorom „rozmawiać" i aktualizować znaczenie wg kontekstu
     (to samo słowo znaczy co innego w różnych zdaniach).
  4. **MLP / feed-forward** — bloki przetwarzające wektory równolegle; tu siedzi duża część „wiedzy".
  5. Naprzemiennie attention → MLP → attention..., na końcu **softmax** → rozkład prawdopodobieństwa
     następnego tokenu.
- **Generacja = powtarzane przewidywanie następnego tokenu.** Model dostaje tekst, przewiduje next
  token, dokleja, powtarza (autoregresja). „Temperatura" steruje losowością wyboru.
- **Softmax** zamienia dowolne liczby (logity) w rozkład prawdopodobieństwa (dodatnie, sumują się do 1).
- **Embeddingi żyją w przestrzeni o tysiącach wymiarów** — model ma zaskakująco dużo „miejsca" na
  kodowanie pojęć; pojedynczy wektor niesie też kontekst, nie tylko samo słowo.

## Jak korzystać (legalnie)

- Oglądać za darmo na YouTube. Kolejność: seria „Neural networks" od rozdz. 1.
- Transkrypt dowolnego wideo: `./scripts/fetch_transcript.sh "<url>" ./transcripts` → destyluj do notatki.
