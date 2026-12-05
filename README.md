# 🏏 IPL Data Analysis (2008–2022)



An end-to-end Indian Premier League (IPL) data analysis project covering **15 seasons (2008–2022)** across **950 matches** and **225,954 deliveries**, combining data cleaning, Jupyter Notebook exploration, SQL queries, and visual analytics.
**GitHub Repository:** [github.com/NehaLokhande874/ipl-data-analysis-powerbi](https://github.com/NehaLokhande874/ipl-data-analysis-powerbi)

---


---



## 📊 Dashboard Preview

![IPL Data Analysis](IPL_Data_Analysis.png)

![Player and Match Analysis](Player%20and%20%20Match_Analysis.png)



---



## 📁 Dataset & Data Modeling

**Tables:** `matches` and `deliveries` modeled in a **1-to-many (`1:*`)** relationship on `ID`.
**Scope:** 15 IPL seasons (2008–2022), 950 matches, and 225,954 ball-by-ball deliveries.
**Cleaned Datasets Included:** `deliveries_clean.csv` and `matches_final.csv`.


---



## 🧹 Data Cleaning & Preparation

Standardized team names and resolved duplicate stadium labels and venue city suffixes.
Ordered seasons chronologically so time-series trends and charts display in proper sequence.


---



## 📈 Key Metrics & Analysis Highlights

**Core Metrics:** Total Seasons, Total Matches, Total Teams, Total Runs, Total Wickets, Fours, Sixes, and Bowler Wickets.
**Interactive & Analytical Views:** Multi-page report structure (`Page 1` and `Page 2`), dependent slicers, a **Reset Filters** action, and dedicated player and match breakdowns.
**Notebook & SQL:** Exploratory and analytical work documented in `IPL_Data_Analysis.ipynb`, paired with SQL queries in `IPL Project.sql`.


---



## 📂 Repository Contents

`IPL_Data_Analysis.ipynb` — Jupyter Notebook with data analysis and visualizations
`matches_final.csv` — Cleaned matches dataset
`deliveries_clean.csv` — Cleaned ball-by-ball deliveries dataset
`IPL Project.sql` — SQL queries for IPL analysis
`IPL_Data_Analysis.png` — Dashboard overview visual
`Player and Match_Analysis.png` — Player and match analysis visual
`README.md` — Project documentation
take this dont remove anything just add what i needed

