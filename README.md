# 🌱 Renewable Energy Capacity Analysis in Poland

> **Regional Distribution, Energy Mix & Development Opportunity** — an end-to-end
> data analysis portfolio project covering data cleaning, SQL aggregation, Python
> EDA, and Tableau dashboarding on Poland's 2019 renewable power plant dataset.

[![Status](https://img.shields.io/badge/status-completed-brightgreen)]()
[![Tools](https://img.shields.io/badge/tools-Sheets%20%7C%20BigQuery%20%7C%20Python%20%7C%20Tableau-0F2540)]()
[![Year](https://img.shields.io/badge/data-2019-F5A623)]()
[![Records](https://img.shields.io/badge/records-3%2C451-27AE60)]()

🔗 **Live Tableau dashboard:** [Renewable Energy Power Plant in Poland](https://public.tableau.com/app/profile/muhammad.laras/viz/RenewableEnergyPowerPlantinPoland/FinalDashboard)

---

## 📌 Project Overview

This portfolio project answers a core stakeholder question:

> **"How is renewable energy capacity distributed across Poland, which energy
> sources dominate, and which regions may need further development analysis?"**

The analysis walks through a complete data analyst workflow on a real-world
dataset of **3,451 renewable power plants in Poland** — moving from raw CSV
exploration in Google Sheets, to SQL aggregation in BigQuery, to deep EDA and an
opportunity index in Python, and finally to an interactive Tableau dashboard for
stakeholders.

**Final deliverable:** an opportunity index that flags Polish regions most
likely to benefit from further renewable energy feasibility study.

---

## 🛠️ Tools & Skills Demonstrated

| Tool | Role in the project | Skills |
|---|---|---|
| 🟢 **Google Sheets** | Initial exploration | Data quality checks, helper columns, pivot tables, first charts |
| 🔵 **BigQuery (SQL)** | Aggregation & ranking | `COALESCE`, `CAST`, `CASE WHEN`, window functions, `RANK()`, CTEs |
| 🟠 **Python (Jupyter)** | Deep EDA & opportunity index | pandas groupby, matplotlib visualisations, weighted ranking score |
| 🟣 **Tableau Public** | Stakeholder communication | KPI cards, multi-chart dashboard, interactive filters |

**Core analyst skills:** data cleaning · SQL aggregation · EDA · scoring models
· dashboard design · business storytelling.

---

## 📊 Dataset

- **Raw file:** `Data/Raw_renewable_power_plants_PL.csv`
- **Cleaned file:** `Data/cleaned_renewable_power_plants_PL.csv`
- **Rows:** 3,451 plants
- **Columns:** 14 (including the derived `capacity_category` column)
- **Year:** 2019
- **Coverage:** all 16 Polish voivodeships (regions)

### Schema (cleaned dataset)

| Column | Description |
|---|---|
| `capacity_mw` | Installed electrical capacity in megawatts |
| `energy_source_level_1` | Top-level source (Renewable energy) |
| `energy_source` | Wind / Solar / Hydro / Bioenergy |
| `energy_source_level_3` | Sub-source detail (often `Not specified`) |
| `technology` | Technology detail (often `Not specified`) |
| `data_source` | Issuing authority (Urzad Regulacji Energetyki) |
| `nuts_1_region` / `nuts_2_region` / `nuts_3_region` | NUTS regional codes |
| `region` | Polish voivodeship |
| `district` | District name |
| `plant_id` | Unique plant identifier (originally `URE_id`) |
| `as_of_year` | Year of record (2019) |
| `capacity_category` | Small (<1 MW) · Medium (1–<10 MW) · Large (≥10 MW) |

### Initial findings

| Metric | Value |
|---|---|
| Total capacity | **9,106 MW** |
| Number of plants | **3,451** |
| Average capacity | 2.64 MW |
| Median capacity | 0.60 MW |
| Maximum capacity | 230 MW |
| Minimum capacity | 0.001 MW |

> **Insight:** the average (2.64 MW) far exceeds the median (0.60 MW), meaning
> a small number of large plants pull the mean upward. This was the trigger
> for analysing both **plant count** and **installed capacity** separately.

---

## 🔄 Analysis Workflow

```
   ┌────────────┐     ┌────────────┐     ┌────────────┐     ┌────────────┐
   │ Spreadsheet│ ──▶ │  BigQuery  │ ──▶ │   Python   │ ──▶ │  Tableau   │
   │  EXPLORE   │     │ AGGREGATE  │     │  DEEP EDA  │     │COMMUNICATE │
   └────────────┘     └────────────┘     └────────────┘     └────────────┘
   Quality checks     SQL cleaning       pandas EDA         KPI cards
   Helper columns     KPI queries        Opportunity        Multi-chart
   Pivot tables       Window funcs       index model        dashboard
   First charts       RANK() logic       Visualisations     Filters
```

Each tool contributes a different lens — together they form one end-to-end
story from raw CSV to stakeholder dashboard.

---

## ❓ Key Analytical Questions

1. What is the total renewable energy capacity in Poland?
2. Which renewable energy source contributes the largest capacity?
3. Which regions have the highest renewable energy capacity?
4. Which regions have the highest number of renewable power plants?
5. Does having more power plants always mean having higher total capacity?
6. Which energy source dominates each region?
7. Are renewable capacities concentrated in only a few regions?
8. Which regions may need further renewable energy development analysis?

---

## 🔑 Key Findings

### By energy source

| Source | Plants | Capacity (MW) | Share |
|---|---:|---:|---:|
| **Wind** | 1,207 | **5,917.24** | 64.98% |
| Bioenergy | 369 | 1,738.24 | 19.09% |
| Hydro | 771 | 973.09 | 10.69% |
| Solar | 1,104 | 477.68 | 5.25% |

### Top 5 regions by capacity

| Region | Plants | Capacity (MW) |
|---|---:|---:|
| **Zachodniopomorskie** | 269 | **1,675.83** |
| Kujawsko-pomorskie | 409 | 1,040.89 |
| Wielkopolskie | 387 | 942.77 |
| Pomorskie | 228 | 784.79 |
| Mazowieckie | 254 | 760.15 |

### Headline insights

- 🌬️ **Wind dominates** — Wind contributes ~65% of total installed capacity,
  far ahead of every other source.
- ☀️ **Solar is widespread but small** — 1,104 solar plants, but only 5.25%
  of capacity. Strong signal for distributed, smaller-scale development.
- 📍 **Capacity is concentrated** — the top 3 regions
  (Zachodniopomorskie, Kujawsko-pomorskie, Wielkopolskie) together account for
  the majority of installed capacity.
- ⚖️ **Plant count ≠ installed capacity** — Kujawsko-pomorskie has more plants
  than Zachodniopomorskie (409 vs. 269) but ~40% less total capacity. Plant
  size, not count, drives capacity strength.
- 📐 **Outliers skew the average** — Mean (2.64 MW) > median (0.60 MW).
  72.7% of all plants are Small (<1 MW); only 4.5% are Large (≥10 MW).

---

## 💡 Business Recommendations

1. **Evaluate on count AND capacity.** Review renewable development by both
   number of plants and total installed MW — neither metric alone tells the
   full story.
2. **Run feasibility studies in low-capacity regions.** Prioritise regions
   surfaced by the opportunity index for assessments of land availability,
   grid connection, resource potential and policy support.
3. **Lean on wind, but unlock solar opportunities.** Wind remains the
   strongest contributor; solar has clear room for distributed, smaller-scale
   energy development.

---

## 🧮 Opportunity Index (highlights)

A simple weighted ranking flags regions most likely to need further
feasibility analysis. Each region gets three ranks (lowest = highest score):

```
opportunity_score = 0.5 × low_capacity_rank
                  + 0.3 × low_plant_count_rank
                  + 0.2 × low_avg_capacity_rank
```

This is intentionally beginner-friendly and **exploratory** — useful for
screening regions, not for final investment decisions.

> Implementation: see `Sql/Create_Simple_Development_Opportunity_Index.sql` and
> the Python version inside `Notebooks/Renewable_Energy_Capacity_Analysis_in_Poland.ipynb`.

---

## 📁 Repository Structure

```
.
├── Data/
│   ├── Raw_renewable_power_plants_PL.csv          # Original raw dataset
│   └── cleaned_renewable_power_plants_PL.csv      # Cleaned (3,451 × 14)
│
├── Sql/                                           # BigQuery scripts
│   ├── Cleaned_Table.sql                          # COALESCE + CAST + CASE WHEN
│   ├── Total_KPI_Query.sql                        # Headline KPI query
│   ├── Capacity_by_Energy_Source.sql              # Window function share %
│   ├── Capacity_by_Region.sql
│   ├── Ranking_Region_by_Capacity_and_Plant_Count.sql
│   ├── Energy_Mix_by_Region.sql
│   ├── Find_Regions_Below_Average_Capacity.sql    # CASE WHEN labelling
│   └── Create_Simple_Development_Opportunity_Index.sql
│
├── Notebooks/
│   └── Renewable_Energy_Capacity_Analysis_in_Poland.ipynb
│
├── Dashboard/
│   ├── Final_Dashboard_Screenshoot.png
│   └── Tableau_Dashboard_link.txt
│
├── Images/                                        # Workflow screenshots
│   ├── Googlesheet_chart_1.png … Googlesheet_chart_5.png
│   ├── sql_1.png … sql_7.png
│   ├── Python_1.png … Python_6.png
│   ├── Tableau_Data_Source.png
│   └── Tableau_Final_Dashboard_Screenshoot.png
│
├── Report/
│   └── Renewable_Energy_Poland_Portfolio.pdf      # 31-slide portfolio deck
│
└── README.md
```

---

## 🚀 How to reproduce

### 1. Spreadsheet pass (Google Sheets)
Open `Data/cleaned_renewable_power_plants_PL.csv` in Google Sheets. Build pivot
tables by `energy_source`, `region`, and `capacity_category`.

### 2. SQL pass (BigQuery)
Create a dataset, upload `Data/cleaned_renewable_power_plants_PL.csv`, then run
the scripts in `Sql/` in this order:

1. `Cleaned_Table.sql`
2. `Total_KPI_Query.sql`
3. `Capacity_by_Energy_Source.sql`
4. `Capacity_by_Region.sql`
5. `Ranking_Region_by_Capacity_and_Plant_Count.sql`
6. `Energy_Mix_by_Region.sql`
7. `Find_Regions_Below_Average_Capacity.sql`
8. `Create_Simple_Development_Opportunity_Index.sql`

### 3. Python pass (Jupyter)

```bash
git clone https://github.com/gegarinditiya11/Renewable-Energy-Poland.git
cd Renewable-Energy-Poland

# (Optional) create a virtual env
python -m venv .venv
source .venv/bin/activate   # Windows: .venv\Scripts\activate

pip install pandas numpy matplotlib jupyter

jupyter notebook Notebooks/Renewable_Energy_Capacity_Analysis_in_Poland.ipynb
```

### 4. Tableau dashboard
🔗 **View live:** [Renewable Energy Power Plant in Poland — Final Dashboard](https://public.tableau.com/app/profile/muhammad.laras/viz/RenewableEnergyPowerPlantinPoland/FinalDashboard)

Or open the screenshot at `Dashboard/Final_Dashboard_Screenshoot.png` for a
quick preview.

---

## 📄 Documents in this repo

- 📊 **`Report/Renewable_Energy_Poland_Portfolio.pdf`** — 31-slide portfolio
  presentation walking through the full analysis (recommended starting point).
- 🖼️ **`Images/`** — every workflow screenshot used in the deck (Google Sheets
  pivots & charts, BigQuery queries & results, Python EDA, Tableau views).
- 📈 **`Dashboard/`** — final dashboard screenshot and a link file pointing to
  the public Tableau workbook.

---

## ⚠️ Limitations

- Data is from **2019 only** — no growth-trend analysis is possible.
- Dataset captures **installed capacity**, not actual generation (MWh produced).
- No cost data → investment feasibility cannot be quantified directly.
- No emissions data → carbon-reduction impact cannot be quantified.
- No latitude/longitude → detailed geospatial mapping is limited.
- The opportunity index is **exploratory**, not an investment recommendation.

## 🧭 Next Steps

- Multi-year dataset to show capacity growth over time
- Add actual generation (MWh) to compare against installed capacity
- Layer in CAPEX / OPEX for project feasibility
- Estimate avoided CO₂ per region/source
- Match supply against regional demand and grid capacity
- Add lat/long for plant-level mapping and spatial clustering

---

## 👤 About Me

**Muhammad Inditiya Gegar Laras** — aspiring Data Analyst, Google Data
Analytics Certificate graduate.

- 📧 **Email:** [Gegarinditiya11@gmail.com](mailto:Gegarinditiya11@gmail.com)
- 💼 **LinkedIn:** [linkedin.com/in/gegarlaras](https://www.linkedin.com/in/gegarlaras)
- 🐙 **GitHub:** [github.com/gegarinditiya11](https://github.com/gegarinditiya11)
- 📊 **Tableau Public:** [public.tableau.com/app/profile/muhammad.laras](https://public.tableau.com/app/profile/muhammad.laras)

> If this project sparks any questions or feedback — I'd love to hear them.

---

## 📜 License & Data attribution

Code in this repository is released under the [MIT License](LICENSE).

The renewable power plant dataset is derived from publicly available data
issued by **Urząd Regulacji Energetyki (URE)** — the Polish Energy Regulatory
Office. All data rights belong to the original publisher.
