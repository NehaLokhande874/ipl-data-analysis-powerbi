# 🏏 IPL Data Analysis (2008–2022)

An end-to-end Indian Premier League (IPL) data analysis project covering **15 seasons (2008–2022)** across **950 matches** and **225,954 deliveries**, combining data cleaning, Jupyter Notebook exploration, SQL queries, and visual analytics.

🔗 **GitHub Repository:** [github.com/NehaLokhande874/ipl-data-analysis-powerbi](https://github.com/NehaLokhande874/ipl-data-analysis-powerbi)

---

## 📊 Dashboard Preview
![IPL Data Analysis](IPL_Data_Analysis.png)
![Player and Match Analysis](Player%20and%20%20Match_Analysis.png)

---

## 🔄 Project Workflow

```mermaid
flowchart LR
    A[Raw Datasets<br/>matches & deliveries] --> B[Data Cleaning<br/>Python & Power Query]
    B --> C[EDA & SQL Analysis<br/>Jupyter Notebook & SQL]
    C --> D[Data Modeling<br/>1:* Relationship on ID]
    D --> E[Interactive Dashboard<br/>KPIs, Slicers & Visuals]
