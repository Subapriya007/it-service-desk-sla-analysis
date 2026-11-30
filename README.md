<div align="center">

# 🎯 IT Service Desk SLA Analysis

### Where are SLAs being missed, and what should be fixed first?

| 🟢 **Excel** | 🔵 **MySQL** | 🟡 **Power BI** |
|:---:|:---:|:---:|
| Cleaning & Pivots | SQL Analysis | Dashboard & DAX |

**24,918 incidents · 4-page interactive dashboard · Actionable recommendations**

</div>

> 📌 **Data note:** This portfolio project uses a **public UCI dataset**. It is not employer data.

---

## ⭐ Dashboard Preview

![Power BI team and process dashboard](screenshots/03_team_process.png)

---

## 📊 Headline Numbers

<div align="center">

| 🎫 Incidents | ✅ SLA Met | ❌ SLA Breached | ⏱️ Avg Resolution | 🔁 Avg Transfers |
|:---:|:---:|:---:|:---:|:---:|
| **24,918** | **63.4%** | **36.6%** | **177.8 hrs** | **0.94** |

</div>

## 🔍 Top Insights

| Finding | Evidence | Recommended action |
|---|---|---|
| 🔀 **Transfers go with SLA misses** | SLA met falls to **25.0%** at 3+ transfers | Route correctly the first time |
| 👤 **Unassigned tickets lag** | **2,157** incidents, **48.6%** SLA met | Assign every ticket promptly |
| 🚩 **Group 25 needs attention** | **42.8%** SLA met, **251.9** avg resolution hours (lowest SLA among top 10 groups) | Review backlog and escalations |
| 🔄 **Reopened incidents struggle** | **24.4%** SLA met vs **63.9%** | Investigate reasons for reopening |
| 📚 **Knowledge article gap** | **26.8%** SLA met when used vs **69.5%** | Check which incident types use articles |
| 🏋️ **Workload is concentrated** | Group 70 handles **37.9%** of incidents, **83.8%** SLA met | Study its practices and capacity risk |

---

## 🖥️ Dashboard Tour

### 🧭 Contents
![Contents page](screenshots/01_contents.png)

### 📈 SLA Overview: How are we performing?
![SLA Overview page](screenshots/02_sla_overview.png)

### 👥 Team and Process: Where does the process slow down?
Workload by group, team scorecard, SLA by number of transfers and a day-hour SLA heatmap (shown in the Dashboard Preview).

### 💡 Patterns and Insights: What should we fix first?
Knowledge article use, reopened incidents and priority actions.

![Patterns and Insights page](screenshots/04_patterns_insights.png)

---

## 🛠️ How I Built It

| Step | Tool | Work done |
|:---:|---|---|
| 1 | **Excel** | Data cleaning, helper columns and six pivot analyses |
| 2 | **MySQL** | Table creation, validation, KPIs, Top N, CTE and LAG window function |
| 3 | **Power BI** | DAX measures, heatmap, KPI cards and page navigation |

## 📂 Explore the Files

| Folder | Contents |
|---|---|
| 📁 [data](data) | Cleaned CSV and Excel pivot workbook |
| 📁 [sql](sql) | [Create table](sql/01_incident_createtable.sql) · [Validation](sql/02_Validation.sql) · [Analysis](sql/03_incident_data_analysis.sql) |
| 📁 [powerbi](powerbi) | Power BI dashboard (.pbix) |
| 📁 [screenshots](screenshots) | Dashboard page images |

---

## ⚠️ Limitations
- Results show **associations, not causes**. Harder incidents may need more transfers or knowledge articles.
- About 98% of incidents were opened from March to May 2016, so month-over-month trends are not reliable.
- 1,556 incidents have no resolution date.

## 🗃️ Dataset
- **Source:** [Incident Management Process Enriched Event Log](https://archive.ics.uci.edu/dataset/498/incident+management+process+enriched+event+log), UCI Machine Learning Repository (anonymised ServiceNow log)
- **Analysed:** one row per incident, opened 29 Feb 2016 to 16 Feb 2017
- **License:** CC BY 4.0
- **Citation:** Amaral, C., Fantinato, M., & Peres, S. (2018). Incident management process enriched event log. https://doi.org/10.24432/C57S4H
- The raw file is not included here. Download it from the source link.

---

## 👩‍💻 About Me
**Subapriya Radhakrishnan**, Data Analyst, Karaikudi, India

4+ years of experience in business and quality analysis.
**Skills:** SQL · Power BI · Advanced Excel · Python · ETL
