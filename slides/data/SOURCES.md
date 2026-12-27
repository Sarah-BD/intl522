# Day 01 figure and number sources

Verified 2026-08-17. Every figure in `day01-introduction.qmd` traces to one of these. Re-verify before teaching — several of these series are revised annually, and two were revised in ways that change the story.

## Global economy

| Claim | Value | Year | Source |
|---|---|---|---|
| World GDP, nominal | $118.35 trillion | 2025 | World Bank WDI `NY.GDP.MKTP.CD` |
| World GDP, PPP | $211.17 trillion | 2025 | World Bank WDI `NY.GDP.MKTP.PP.CD` |
| US / EU / China shares | 26.0% / 17.9% / 16.5% | 2025 | WDI `NY.GDP.MKTP.CD` |

### Population and output by income group — `income-group-shares.csv`

Both series pulled from the same July 2026 WDI vintage, so the classification behind them is identical. Population sums exactly to the world total; the GDP group figures sum to about $8.7 billion above the published world aggregate, which is an ordinary WDI reconciliation quirk and is invisible at slide resolution.

| Income group | Population 2025 | Share | GDP 2025 | Share |
|---|---|---|---|---|
| High | 1,423,739,902 | 17.3% | $76.88T | 65.0% |
| Upper-middle | 3,078,912,188 | 37.5% | $33.53T | 28.3% |
| Lower-middle | 2,945,282,634 | 35.9% | $7.31T | 6.2% |
| Low | 767,490,169 | 9.3% | $0.64T | 0.5% |
| **World** | **8,215,424,893** | 100% | **$118.35T** | 100% |

Indicators `SP.POP.TOTL` and `NY.GDP.MKTP.CD`, aggregates HIC/UMC/LMC/LIC/WLD.

### Treemap — `gdp-top-economies.csv`

Country GDP values are **IMF World Economic Outlook, October 2025** (world total roughly $117 trillion), not WDI. The two sources differ slightly; the treemap caption says which one it uses. Income-group labels are the World Bank FY2027 classification, effective July 1, 2026, verified against the World Bank Countries API.

FY2027 moves relevant to this list: **Philippines and Vietnam** rose from lower-middle to upper-middle. Russia has been high income since FY2025. Argentina, South Africa, and Iran did not move. **Taiwan is not classified by the World Bank** and is labelled as such in the figure.

## Extreme poverty

| Claim | Value | Year | Source |
|---|---|---|---|
| International poverty line, revised | $3.00/day, 2021 PPP | effective June 5, 2025 | World Bank June 2025 poverty-line factsheet |
| Previous line | $2.15/day, 2017 PPP | superseded | same |
| Headcount, current line | 847 million / 10.4% | 2024 | World Bank update, March 2026; cross-checked against PIP/WDI `SI.POV.DDAY` |
| Revision effect, same year | 838M (new line) vs 713M (old line) | 2022 | World Bank factsheet |
| Long-run series | 43.4 (1990), 36.2 (2000), 21.0 (2010), 11.1 (2018), 11.4 (2020), 10.4 (2024) | — | `SI.POV.DDAY`, $3.00/2021 PPP basis |
| COVID increase | +71 million | 2020 vs 2019 | World Bank; measured on the old $2.15 line — **not re-estimated on the new basis** |
| Higher lines | $4.20 → 18.9%; $8.30 → 46.1% | 2024 | `SI.POV.LMIC`, `SI.POV.UMIC`, 2021 PPP |
| Sub-Saharan Africa share of the extreme poor | 67%, against ~16% of world population | 2024 | Our World in Data citing World Bank |

## Fragility and conflict — `fcs-poverty.csv`

| Claim | Value | Year | Source |
|---|---|---|---|
| Economies on the FCS list | 37 (21 conflict, 16 high institutional and social fragility) | FY2026, list dated July 8, 2025 | World Bank FCS List FY26 |
| Share of the world's extreme poor in FCS | ~50% (421 million below $3.00/day) | 2024 | World Bank, *Fragile and Conflict-Affected Situations*, June 27, 2025 |
| Share of world population in FCS | ~15% (over 1 billion people) | 2026 | World Bank Data Blog, April 9, 2026 |
| Poverty rate, FCS vs other developing | ~40% vs ~6% | 2024–25 | World Bank, June 2025 |
| Projection | nearly 60% of the world's extreme poor in FCS by 2030 (435 million) | proj. 2030 | World Bank, June 2025 |
| Earlier projection, for contrast | "up to two-thirds by 2030" | stated 2020 | World Bank, Feb 27, 2020 |
| FCS per-capita GDP | −1.8%/yr since 2020, vs +2.9%/yr in other developing economies | 2020–25 | World Bank, June 2025 |
| State-based armed conflicts | 65 — highest since the series began in 1946; 8 interstate, most since 1945 | 2025 | UCDP, released June 2026 |
| Forcibly displaced | 117.8 million, down 4% — first decline in a decade | end-2025 | UNHCR Global Trends 2025 |

*Note:* the World Bank's own June 2025 report says 39 economies because it used the FY2025 list; the FY2026 list published six weeks later has 37. The deck uses 37. A newer FCV strategy covering 2026–2030 was published June 8, 2026 and says "more than half of the world's extreme poor," consistent with the 50% figure.

*Not verified:* a claim that the Bank replaced FCS terminology with FCV and split the list in two as of July 2026. Not used in the deck.

## Inequality — `inequality-between-within.csv`

Theil decomposition of global income inequality, share attributable to each component:

| Year | Between countries | Within countries |
|---|---|---|
| 1820 | 11% | 89% |
| 1980 | 57% | 43% |
| 2020 | 32% | 68% |

Source: World Inequality Report 2022, Figure 6 (Chancel, Piketty, Saez, Zucman et al.). The figure in the deck is **rebuilt from the reported values rather than reproduced**, because the report's own licensing is self-contradictory — the PDF carries a Creative Commons 4.0 badge and also states that reproduction is prohibited without publisher permission, and Harvard University Press sells it as a book. Rebuilding from the numbers sidesteps the question entirely.

Additional context used in the private points file:

- Between-country convergence stalled from about 2015 and did not decrease after 2018; in 2020 it registered a small increase (Milanovic, "The Three Eras of Global Inequality, 1820–2020," *World Development*, 2024).
- In 2020 the between-country component alone raised global inequality by about 3.3% relative to 2019, roughly three times the increase across the entire Asian financial crisis, while within-country changes offset by about −1.2% (World Bank, Garcia Rojas, Yonzan & Lakner, April 2025).
- Global Gini: World Bank/PIP puts it at 70 (1990) → 62 (2019) → ~62.6 (2020). Milanovic's series runs 70 (2000) → 60 (2018). The levels differ because of income-versus-consumption bases and survey-versus-tax anchoring.
- World Inequality Report 2026 exists and is current: top 10% take 53% of global income and hold 75% of global wealth; bottom 50% take 8% and hold 2%. It does **not** appear to republish the between/within Theil decomposition, so WIR2022's 2020 point remains the most recent confirmed value.

*Not verified:* any World Bank global Gini point estimate after 2020; whether between-country inequality continued rising in 2021–2024. The deck says convergence "stalled since roughly 2015, and in 2020 it reversed," which is what the evidence supports, and the points file flags that anything past 2020 is projection.

## Multidimensional poverty — additional detail from the 2025 report

Beyond the headline figures above, the 2025 global MPI report is organized around climate-hazard overlap rather than conflict:

- 887 million of the 1.1 billion MPI-poor (78.8%) are exposed to at least one climate hazard; 651 million to two or more; 309 million to three or four; about 11 million to all four.
- Hazards are defined as high heat (≥30 days/yr at ≥35°C), drought (12-month SPEI below −1), floods (EM-DAT threshold events), and air pollution (annual PM2.5 above 35 µg/m³).
- 64.5% of the multidimensionally poor (740 million) live in middle-income countries.
- 501 million (43.6% of the poor) are in *severe* multidimensional poverty.
- 83.5% of the poor are rural, though rural areas hold 54.9% of population.
- Fastest recent reducers: Benin, Cambodia, Tanzania. Long-series success cases: India 55.1% (2005–06) → 16.4% (2019–21); Bangladesh 30.5% (2014) → 11.5% (2022); Nepal 58.3% (2006) → 16.4% (2022).
- Afghanistan is one of the few countries whose MPI rose over the trend period.

**Licensing caution.** The general HDR terms page says CC BY 3.0 IGO, while Oxford's research archive records this specific report as CC BY-NC-ND 4.0. Because UNDP and OPHI co-publish it, the two may genuinely differ. Treat CC BY-NC-ND as operative until confirmed, which means the report's figures should **not** be copied into a repo licensed CC BY-NC 4.0. Rebuild from the OPHI data tables instead — Table 1, "National Results," carries the headline incidence, and Table 8, "All MPI Data 2010–2025," is the master file.

### The rebuilt Figure 3

The report's Figure 3 compares multidimensional and monetary poverty across 109 countries as a ranked horizontal bar chart in portrait orientation, 874 × 1160 pixels, with country labels at roughly 5pt. It cannot be fitted onto a 16:9 slide legibly.

`data/make-mpi-scatter.R` rebuilds the comparison as a scatter of multidimensional against monetary poverty incidence with a 45-degree reference line, merging OPHI Table 1 with World Bank `SI.POV.DDAY` at the most recent year per country. The deck plots it from `data/mpi-vs-monetary.csv` and falls back to a placeholder if that file is absent.

The report's own note states that of the 109 countries with multidimensional data, **64** also had monetary poverty data collected within three and a half years of the multidimensional survey, and those are the ones shown with black dots. The rebuild's country count will differ from 64 depending on how the World Bank series is filtered, so the script reports its own count and the slide should use that rather than the report's.

The original screenshot is kept for reference at `teaching-notes/reference/mpi2025-figure3-original.png`, outside the published tree.

## Income classifications

FY2027 thresholds, published July 2026, GNI per capita by the Atlas method:

| Category | Threshold | Countries |
|---|---|---|
| Low income | ≤ $1,175 | 25 |
| Lower-middle income | $1,176 – $4,635 | 47 |
| Upper-middle income | $4,636 – $14,375 | 59 |
| High income | > $14,375 | 87 |

218 economies classified. **IDA operational cutoff is $1,365** — a different number from the low-income ceiling; 78 countries currently IDA-eligible.

FY2027 movers: Jordan, Micronesia, Philippines, Sri Lanka, Vietnam to upper-middle income; Togo to lower-middle income (via a population-estimate revision, not real growth). Earlier: Cabo Verde, Costa Rica, Samoa up and Namibia down in FY2026; Bulgaria, Palau, Russia to high income in FY2025.

## Human development

| Claim | Value | Year | Source |
|---|---|---|---|
| Most recent HDR | *HDR 2025: A Matter of Choice — People and Possibilities in the Age of AI* | pub. May 6, 2025 | UNDP |
| Latest actual HDI data year | 2023 (2024 figures are projections) | — | HDR 2025 Technical Notes |
| Global HDI | 0.756 | 2023 | HDR 2025 Statistical Annex |
| World trend | 0.608 (1990), 0.651 (2000), 0.707 (2010), 0.731 (2015), 0.742 (2020), 0.742 (2021), 0.752 (2022), 0.756 (2023) | — | HDR 2025 HDI Trends Table |
| IHDI | 0.590; 22.0% lost to inequality | 2023 | HDR 2025 Statistical Annex |
| Slowdown | 2024's projected increase is the smallest since the index began in 1990 | 2024 | HDR 2025 key messages |
| Divergence | Gaps between low-HDI and very-high-HDI countries widened for a fourth consecutive year, reversing a two-decade trend | 2025 | HDR 2025 key messages |
| Uneven recovery | More than a quarter of countries were still below their pre-2019 HDI level | 2023 | HDR 2023/24 key messages |

### The vintage problem — important

HDR 2021/22 reported that global HDI declined in **both 2020 and 2021**, the first two consecutive declines in the index's history, with over 90% of countries falling in one of those years and more than 40% in both. The HDR 2025 back-series shows 2020 and 2021 **flat at 0.742**, because UNDP revises the whole historical series each year as underlying GNI, life-expectancy, and schooling data are updated.

Both statements are accurate about their own vintage. The deck presents this explicitly. Do not silently pick one.

*Not verified:* the exact original-vintage HDI values UNDP published for 2019–2021. Secondary sources cite 0.739 → 0.732; this could not be confirmed against a primary UNDP passage, so the deck does not state those numbers.

## Multidimensional poverty

| Claim | Value | Year | Source |
|---|---|---|---|
| Latest global MPI | *Overlapping Hardships: Poverty and Climate Hazards* | pub. Oct 17, 2025 | UNDP / OPHI |
| Multidimensionally poor | 1.1 billion (18.3%) | survey data 2013–2023 | same |
| Population covered | 6.3 billion across 109 countries | — | same |
| Children | 27.8% of children vs 13.5% of adults; more than half the MPI-poor are children | — | same |
| Concentration | Sub-Saharan Africa 565M + South Asia 390M = ~83% | — | same |

*Not verified:* a published figure for the overlap between the MPI-poor and the monetary-poor. The deck therefore says the two counts describe different populations without asserting an overlap percentage.

## Income–HDI divergence examples

From HDR 2025 Statistical Annex Table 1, 2023 data. "Gap" is GNI-per-capita rank minus HDI rank.

| Country | HDI | HDI rank | GNI/capita (PPP$) | Gap |
|---|---|---|---|---|
| Qatar | 0.886 | 43 | $105,353 | −39 |
| Kuwait | 0.852 | 52 | $56,612 | −29 |
| Equatorial Guinea | 0.674 | 133 | $12,762 | −24 |

## Development finance landscape

| Claim | Value | Year | Source |
|---|---|---|---|
| USAID stop-work order | Jan 24, 2025 | — | State Department order |
| USAID dissolved into State | July 1, 2025; over 80% of programs terminated | — | contemporaneous reporting |
| US foreign assistance | $73.5B (FY2024) → $47.3B (FY2025), −35.6%, lowest since FY2004 | 2025 dollars | Pew Research, July 21, 2026, using ForeignAssistance.gov |
| DAC ODA | $174.3B, −23.1% real — largest annual drop on record; 0.26% of donor GNI | 2025 preliminary | OECD, April 2026 |
| Donor cuts | US −56.9%, Germany −17.4%, France −10.9%, UK −10.8%, Japan −5.6% | 2025 | OECD |
| Met the 0.7% target | Norway 1.03%, Luxembourg 0.99%, Sweden 0.85%, Denmark 0.72% | 2025 | OECD |
| World Bank Group commitments | $161.9B (IBRD 40.9, IDA 39.9, IFC 71.7, MIGA 9.5) | FY2025 | World Bank |
| IDA21 | $100B financing power from $23.7B in pledges | FY2026–28 | World Bank |
| Regional MDBs | ADB ~$40B; IDB $23.4B; EBRD €16.6B; AfDB $11B; AIIB $8.41B | 2024 | respective annual reports |
| UNDP | $4.9B total, only 12% core | 2024 | UNDP Funding Compendium |
| Remittances to LMICs | $685B, exceeding ODA and FDI combined | 2024 | World Bank Migration and Development Brief 40 |
| Gates Foundation | $9B/year payout target; spend-down and closure by end of 2045 | announced 2025–26 | Gates Foundation |
| SDG progress | 35% of targets on track or moderate; ~50% too slow; 18% stalled or regressed | 2025 | UN SDG Report 2025 |

### Contested material — handle carefully

Modeled mortality projections from the aid cuts exist in the Lancet family: a July 2025 *Lancet* paper projecting 14.1 million additional deaths by 2030 under near-total USAID defunding, and a February 2026 *Lancet Global Health* paper projecting up to 22.6 million under a severe global-defunding scenario. These are **forecasts from statistical models, not observed deaths**, and they are under active methodological dispute — the findings are sensitive to model specification and to how spending was binned, and code and data were not released for replication. The deck does not put a mortality number on screen. See `teaching-notes/day01-points.md`.

## Items to re-verify before class

- IMF lending capacity: the only figure found (~$932B) is dated December 2023. Not used in the deck.
- Number of active IMF programs: not verified. Not used in the deck.
- China's Belt and Road lending: only the portfolio shift is verified (infrastructure 65%→31%, rescue lending 13%→58%, 2014 vs 2021, AidData). No clean peak-versus-current annual dollar figure. The deck states the shift, not a dollar amount.
- 2025 remittances total: not published at time of writing; 2024 is the latest verified year.
- The $4 trillion annual SDG financing gap is a widely repeated UN-system figure that could not be traced to a single canonical methodology. Not used in the deck.
