# The Skool, analys av YH-ansökningar 2025

Analys av Myndigheten för yrkeshögskolans (MYH) beslut för ansökningsomgången 2025, gjord med SQL i DuckDB. Syftet är att hjälpa utbildningsanordnaren The Skool att fatta datadrivna beslut om vilka utbildningar de ska söka.

## Data

- **Källa:** MYH, *Resultat ansökningsomgång 2025* (`data/myh_2025_raw.xlsx`)
- **Tabell 3:** en rad per ansökan (1 184 ansökningar)
- **Tabell 4:** en rad per ansökan och kommun, för ansökningar i flera kommuner (836 rader, 295 ansökningar)

## Struktur

| Fil | Innehåll |
|---|---|
| `sql/exercise_0.sql` | Läser in Tabell 3 till DuckDB |
| `sql/exercise_1.sql` | Uppgift 1, frågor A - I |
| `sql/exercise_2.sql` | Uppgift 2, tre egna frågor (set operation, regex, window function) |
| `notebooks/exercise_3.ipynb` | Uppgift 3, Python + DuckDB, kombinerar Tabell 3 och 4 |
| `images/` | Skärmdumpar till README |

## Så kör du projektet

```bash
uv sync                                    # installerar rätt paket
duckdb the_skool.duckdb < sql/exercise_0.sql   # läser in Tabell 3
```

Öppna sedan `notebooks/exercise_3.ipynb` och välj `.venv` som kernel. Databasfilen (`the_skool.duckdb`) ingår inte i repot och skapas av stegen ovan.

## Resultat

### Uppgift 1. EDA

Jag utforskade datan och besvarade grundläggande frågor om ansökningarna. Fråga a och b visar att Data/IT har 220 ansökningar, tredje flest, men bara 31 beviljade. Det är lägst bland de stora områdena, och därför valde jag att undersöka Data/IT vidare i uppgift 2.

Under arbetet upptäckte jag också att 'Flera kommuner' inte är ett riktigt län. Jag exkluderade därför det i frågan om topp 5 län och löser sedan problemet i uppgift 3. I fråga I om utbildningar som innehåller ordet AI gav LIKE '%AI%' 48 ansökningar och 38 unika namn. ILIKE gav falska träffar, eftersom Sustainability och Chain innehåller "ai".

<img src="images/image_1.png" alt="Uppgift 1" width="600">

### Uppgift 2. Datadrivna beslut

- Set operation (EXCEPT): Vilka anordnare sökte inom Data/IT men fick inte en enda ansökan beviljad? Detta för att representera hur hård konkurrensen inom Data/IT är. 49 av 68 anordnare som sökte fick inget beviljat.

- Regex: Hur stor andel av de AI-relaterade Data/IT-utbildningarna beviljas? AI är en trend och innan The Skool satsar på en AI-ansökan bör de veta hur ofta sådana beviljas. 1 av 31 beviljades mot 30 av 189 för övriga Data/IT-utbildningar. 3,2% mot 15,9%.

- Window function (rank): Vilken anordnare leder inom varje utbildningsområde? The Skool behöver kunna se den starkaste konkurrenten i varje område. Nackademin leder Data/IT, TUC Sweden leder tre områden. Flera områden har delade ettor.

<img src="images/image_2.png" alt="Uppgift 2" width="600">

### Uppgift 3. Kombinera Tabell 3 och 4

Tabell 4 har en rad per ansökan och kommun, medan Tabell 3 har en rad per ansökan.
Innan jag kombinerade dem kontrollerade jag att:
- `Antal kommuner` stämmer med antalet rader per ansökan i Tabell 4
- båda tabellerna innehåller samma 295 ansökningar med flera kommuner (`EXCEPT` åt båda hållen)
- de gemensamma kolumnerna har samma värden

Sedan gjorde jag en `LEFT JOIN` från Tabell 3, så att alla ansökningar kom med, och använde
`COALESCE` för att ta Beslut, Län och Kommun från Tabell 4 när de fanns. Resultatet blev
1 725 rader och 1 184 ansökningar, som förväntat.

- **Samma beslut i alla kommuner?** Ja.
- **Hur många ansökningar omfattar flera kommuner?** 295 av 1 184 (24,9 %), ungefär en av fyra.
- **Vilken anordnare är verksam i flest kommuner?** YH Akademin AB, 38 kommuner (räknar alla ansökningar, även avslag).

<img src="images/image_3.png" alt="Uppgift 3" width="420">

## LLM-användning

Jag har använt en LLM som bollplank under labben för att förtydliga vissa frågor och för att slå upp viss syntax. Frågorna, SQL-koden och analysen har jag skrivit själv. Har använt en LLM för att få hjälp med de tekniska avsnitten (data, struktur, körinstruktioner) av denna README. Tog även hjälp på slutet för att justera bredden på mina bilder.