# HNG-Ride-SQL-Business-Analysis
Data Analytics Track – Stage 2A | HNG Internship 2025 Author: Samuel Enemona Salifu
# 🚗 Detecting Performance Insights in Ride-Hailing Operations Using SQL Server

This project explores the operational performance of a ride-hailing company using **Microsoft SQL Server**.  
It focuses on uncovering insights related to **driver consistency**, **revenue growth**, **rider activity**, and **cancellation patterns** between **2021–2024**.

---

## 📊 Project Overview

The analysis is based on four core datasets:

| Table | Description |
|--------|--------------|
| **rraws** | Rider data – signup date, city, email |
| **r_raws** | Ride details – driver, distance, fare, timestamps |
| **draws** | Driver data – name, city, rating |
| **praws** | Payment data – amount, method, payment date |

After cleaning and validation, the refined data (`r_raws_clean`) was used for all subsequent analysis.

---

## 🔍 Key Business Questions Answered

1. **How many riders who signed up in 2021 still took rides in 2024?**  
2. **Which quarter had the biggest YoY revenue growth between 2021–2024?**  
3. **Which drivers are most consistent in their monthly rides?**  
4. **Which city recorded the highest cancellation rate?**  
5. **Who are the top 3 drivers by total revenue per city (June 2021 – Dec 2024)?**  
6. **Which riders took more than 10 rides but never paid with cash?**  
7. **Who are the top 10 drivers eligible for performance bonuses (≥30 rides, rating ≥4.5, cancellation rate <5%)?**

---

## 🧹 Data Cleaning Steps

**Validated Data Integrity Across Fields:**
- **Fare** → Non-negative numeric values.  
- **Driver Rating** → Range 1–5.  
- **Payment Method** → “Cash”, “Card”, or “Wallet”.  
- **Datetime fields** → Converted `signup_date`, `pickup_time`, `dropoff_time`, and `paid_date` into `DATETIME` types.

After cleaning, a refined dataset **`r_raws_clean`** was created and used for all analysis.

---

## 📈 Key Insights

- 🚘 **Driver Consistency:** Top 5 drivers maintained high monthly activity and stable performance since signup.  
- 💸 **Revenue Growth:** Q2 2024 recorded the **highest year-over-year increase** in revenue.  
- 📍 **City Performance:** Lagos had the **highest ride volume** but also higher cancellations, while Abuja maintained top ratings.  
- ⭐ **Bonus Qualification:** 10 top-performing drivers met all criteria for reward eligibility.  

---

## 🛠️ Tools & Technologies

- **Microsoft SQL Server**  
- **T-SQL** (Data Cleaning, Joins, Aggregations, Subqueries, CTEs)  
- **Excel / Power BI (for visualization – optional)**  

---

## 📷 Report and Screenshots

The full business report (PDF) includes:
- Screenshots of SQL queries and results.
- Business interpretations for each question.

🗎 [Download Report (PDF)](./8.sql%20Task.zip)

---

## 👏 Acknowledgments

Special thanks to:
- **Studio3 Launchpad** — for the mentorship and data drilling sessions.  
- **HNG Internship** — for the structure, community, and project-based learning.  
- **Data Science Nigeria (DSN)** — for fostering growth among data professionals.

---

## 🔗 Links

🌐 **Portfolio:** [(https://samvokess88.github.io/portfoliosample.com/)]  
💻 **Medium Article:** [your-medium-link-here](https://medium.com/@ssalifu292/detecting-performance-insights-in-ride-hailing-operations-using-sql-server-3a2879da5a8b)]  
📂 **Project (PDF):** [(https://docs.google.com/document/d/1RiTeENUpCGVUkumvQAVxF-IteKnUGKQM/edit?usp=sharing&ouid=115040519530926104944&rtpof=true&sd=true)]

---

### 📢 Hashtags

`#SQL #DataAnalytics #BusinessIntelligence #HNG #Studio3Launchpad #DSN #PortfolioProject #DataScience #SQLServer`

---

## 📬 Contact

**Author:** Samuel Enemona  
**Email:** [ssalifu292@gmail.com]  
**Portfolio:** [(https://samvokess88.github.io/portfoliosample.com/)]

---

> “Data tells a story — and SQL helps us read it.”

