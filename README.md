https://drive.google.com/file/d/1oGpm7ZQokhm9Fx7kBhHswntPNfOkIlG-/view?usp=sharing

# The Skool - MYH Data Abnalysis 2025

## Introduktion

Detta projekt analyserar resultatet från Myndigheten för yrkeshögskolans (MYH) ansökningsomgång 2025.

Syftet är att hjälpa utbildningsanordnaren The Skool att fatta datadrivna beslut inför framtida utbildningsansökningar, med särskilt fokus på Data/IT

## Dataset 

Datasetet kommer från MYH:s ansökningsomgång 2025. I projektet används tabell 3 från den nedladdade excel-filen.

Datasetet innehåller:
- 1184 ansökningar
- 28 kolumner
- 14 utbildningsområden

## Verktyg och tekniker

- Duckdb
- SQL
- VScode
- Git och Github
- Explpratory Data Analysis
- Window functions
- Set operations
- Regex functions

## Uppgift 1 - Exploratory Data Analysis (EDA)

Syftet med EDA är att undersöka datasetet och identifiera mönster, skillnader och trender bland utbildningsansökningarna. 

## 1a-1c. Ansökningar och beslut per utbildningsområde

De tre utbildningsområden med flest ansökningar var:

Ekonomi, adnimistration och försäljning: 239 ansökningar, varav 86 beviljades och 153 fick avslag.
- Teknik och tillverkning: 221 ansökningar, varav 117 beviljade och 103 fick avslag. 
- Data/IT: 220 ansökningar varav 31 beviljades och 189 fick avslag.

Något jag märkte var att Data/IT hade många ansökningar men att ganska få blev beviljade. Beviljandegraden låg på ungefär 14%.

![Antal ansökningar per utbildningsområde](screenshots/1a_ansokningar.png)
![Antal beviljade](screenshots/1b_beviljade.png)
![Avslagna ansökningar per utbildningsområde](screenshots/1c_avslag.png)


## 1d-1e - Beviljade och avslagna utbildningar inom Data/IT

Här undersökte jag vilka utbildningar inom Data/IT som blev beviljade och vilka som fick avslag.

Technical Operations Specialist blev beviljad två gånger. 
Data Engineer och DevOps Engineer var exempel på utbildningsnamn som förekom flera gånger bland avslagen.

![Beviljade utbildningar inom Data/IT](screenshots/1d_beviljade_data_it.png)
![Avslagna utbildningar inom Data/IT](screenshots/1e_avslag_data_it.png)
## 1f - Utbildningsanordnare inom Data/IT

Här undersökte jag vilka utbildningsanordnares administrativa enheter som fick sina ansökningar beviljade.

Några exemel var Nackademin, EC Utbildning och IT-Högskolan. 

![Utbildningsanordnare inom Data/IT](screenshots/1f_utbildningsanordnare.png)

## 1g - Topp 5 län

De fem länen med flest beviljade ansökningar var: 

- Västra Götaland: 89
- Stockholm: 89
- Skåne: 45
- Jönköping: 19
- Östergötland: 18

Stockholm och Västra Götaland hade lika många beviljade ansökningar.

Jag valde att inte inkludera ansökningar som var markerade med Flera kommuner.

![Topp 5 län](screenshots/1g_topp_5_lan.png)

## 1h - Studieformer

Här undersökte jag hur stor andel av ansökningarna som var på distans eller bunda.

Inom Data/IT:

- 75,45% bunda utbildningar.
- 24,55% distansutbildningar.

Resultatet visar att bunden undervisning var vanligare bland ansökningar inom Data/IT.

![Andel distans och bundna utbildningar](screenshots/1h_studieformer.png)

## 1i - AI utbildningar

Jag använde en regex-funktion för att hitta utbildningsnamn som innehåller ordet AI.
Resultatet visade att dett fanns 48 sådana ansökningar i datasetet.

![Antal AI-utbildningar](screenshots/1i_ai_utbildningar.png)

## Slutsats 

Det jag framför allt märkte var att Data/IT hade många ansökningar men att en stor del fick avslag. 

The Skool bör därför undersöka vilka utbildningar och stuideformer som haft högre beviljandegrad innan de skickar in nya ansökningar.

## Uppgift 2- Datadrivna beslut

I denna uppgift har jag tagit fram de tre efna analysfrpgor som kan hjälpa The Skool inför framtida ansökningar.

## 2a - Window functions

Fråga: Vilken studieform har högst beviljandegrad inom respektive utbildningsområde?

Jag valde denna fråga eftersom det är intressant för The Skool att veta om distans eller bunden undervisning har haft högre beviljandegrad.

Jag använde RANK() och PARTITION BY för att rangordna studieformena inom varje utbildningsområde. 

Resultatet inom Data/IT blev:

- Bunden 16,27% beviljandegrad.
- Distans: 7,41% beviljandegrad.

Resultatet visar att bundna utbildningar hade högre beviljandegrad inom Data/IT under 2025.

![Beviljandegrad per studieform](screenshots/2a_window_functions.png)

## 2b - Set operations

Fråga: Vilka utbildningsnamn inom Data/IT har fått avslag men inte blivit beviljade under 2025?

Jag valde denna fråga för att hjälpa The Skool att
undersöka vilka utbildningar som tidigare fått avslag.

Jag använde EXCEPT för att jämföra utbildningsnamn
som fått avslag med utbildningsnamn som blivit beviljade.

Jag använde även LOWER() och TRIM() för att hantera
stora och små bokstäver samt extra mellanslag.

Resultatet visade att 111 unika utbildningsnamn
hade fått avslag utan att ha blivit beviljade.

Några exempel var:

- .NET Developer
- AI Manager
- Cybersecurity Engineer
- Systemutvecklare Java

![Utbildningsnamn som endast fått avslag](screenshots/2b_set_operations.png)

## 2c - Regex functions

Fråga: Hur hög är beviljandegraden för AI-relaterade
utbildningar jämfört med övriga utbildningar inom Data/IT?

Jag valde denna fråga eftersom AI är ett aktuellt
område inom IT och jag ville undersöka hur många
AI-utbildningar som blev beviljade.

Jag använde regexp_matches() för att hitta ordet AI
i utbildningsnamnen och CASE för att dela upp
ansökningarna i två kategorier.

Resultatet för AI-relaterade utbildningar:

- 30 ansökningar
- 1 beviljad
- 29 avslag
- 3,33 % beviljandegrad

Resultatet för övriga utbildningar inom Data/IT:

- 190 ansökningar
- 30 beviljade
- 160 avslag
- 15,79 % beviljandegrad

Något jag märkte var att AI-relaterade utbildningar
hade lägre beviljandegrad än övriga utbildningar
inom Data/IT.

En begränsning i analysen är att jag endast sökte
efter ordet AI i utbildningsnamnen.

![Beviljandegrad för AI-relaterade utbildningar](screenshots/2c_regex_functions.png)

## Övergripande slutsats

Genom detta projekt har jag lärt mig att använda SQL
och DuckDB för att analysera data.

Mina resultat visar att Data/IT hade många ansökningar
men en låg beviljandegrad. Bundna utbildningar hade
högre beviljandegrad än distansutbildningar inom Data/IT.

Jag såg även att AI-relaterade utbildningar hade
en låg beviljandegrad under 2025.

Min rekommendation till The Skool är att undersöka
tidigare beslut och arbetsmarknadens behov innan
de skickar in nya ansökningar.

Resultaten visar hur ansökningarna gick under 2025,
men inte varför de fick avslag eller blev beviljade.


## Hur man kör projektet

För att köra projektet behöver man ha DuckDB installerat.

## 1. Klona projektet

```bash
git clone https://github.com/isabakde/the_skool_isabella_akdemir.git
cd the_skool_isabella_akdemir
```

## 2. Importera datasetet

```bash
duckdb the_skool.duckdb < sql/00_ingest_data.sql
```

## 3. Kör uppgift 1 - EDA

```bash
duckdb the_skool.duckdb < sql/01_eda.sql
```

## 4. Kör uppgift 2 - Datadrivna beslut

```bash
duckdb the_skool.duckdb < sql/02_data_driven_decisions.sql
```

Datasetet ska ligga i mappen data och resultaten
från analyserna finns dokumenterade i denna README. 
