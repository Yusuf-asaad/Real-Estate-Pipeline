# 🏡 Real Estate AI Investment Engine

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-00000F?style=for-the-badge&logo=mysql&logoColor=white)
![Scikit-Learn](https://img.shields.io/badge/scikit_learn-F7931E?style=for-the-badge&logo=scikit-learn&logoColor=white)
![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)

## 📌 Business Overview
Identifying undervalued real estate assets requires analyzing massive amounts of highly unstructured market data. This project is an **End-to-End Automated Data Pipeline and Machine Learning application** designed to scrape live property listings, engineer predictive features, and calculate the true market value of real estate assets in Saudi Arabia. 

By calculating the mathematical variance between a seller's asking price and an AI-predicted value, this engine acts as a live "Deal Hunter," instantly flagging high-conviction investment arbitrage opportunities.

## 🏗️ Architecture & Tech Stack
This pipeline bridges Data Engineering, Machine Learning, and Business Intelligence:

* **Data Ingestion (ETL):** Python, Selenium (Bypassing dynamic JS-rendering), Pandas
* **Data Warehouse & Transformation:** MySQL Workbench, Advanced SQL Views (`SUBSTRING_INDEX`, `CAST`)
* **Predictive AI Modeling:** `xgboost`, `scikit-learn` (Gradient Boosted Regression, One-Hot Encoding)
* **Executive Command Center:** Power BI, Custom DAX modeling

---

## 🚀 The Data Pipeline Flow

1. **Extraction:** A Python/Selenium web scraper navigates Bayut KSA, extracting unstructured text and pagination data for hundreds of live listings, landing the raw data into a local MySQL database.
2. **Transformation:** A specialized MySQL View dynamically cleans and feature-engineers the raw text dumps into a strict relational matrix (isolating City, District, Property Type, Area SQM).
3. **Machine Learning:** An XGBoost Regressor model ingests the clean SQL View. Trained on historical market patterns, the algorithm predicts the true baseline value of the property.
4. **Algorithmic Evaluation:** A Python investment layer compares the AI prediction to the actual listing price, calculating the `Market_Variance_SAR` and `Discount_Percentage`.
5. **Visualization:** The finalized metrics are loaded into a Power BI Command Center, providing interactive geographic filters and financial KPIs for stakeholders.

---

## 📊 Executive Dashboard
<img width="1366" height="768" alt="Dashboard" src="https://github.com/user-attachments/assets/394c4e0c-e41d-42a4-ba52-53763aa7ef76" />


---

## 📂 Repository Structure
* `/scraper/`: Contains the Selenium web-scraping automation scripts.
* `/database/`: Contains the `bayut_ksa_transformations.sql` schema and view definitions.
* `/machine_learning/`: Contains the XGBoost training pipeline, preprocessing steps, and the `joblib` model artifacts.
* `/dashboard/`: Contains dashboard exports and metric definitions.

## ⚙️ Future Enhancements
* Transitioning the local MySQL database to a cloud-hosted AWS RDS instance.
* Implementing a Windows Task Scheduler/Cron job to automate the Python ETL script to run daily at midnight.
* Expanding the XGBoost training dataset to 10,000+ rows to better map the non-linear pricing disparities between luxury Villas and standard Apartments.
* 
