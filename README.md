# Sustainable Fashion Supply Chain Analytics System

## 📌 Project Overview
This project develops a **relational database system** to analyze sustainability and operational performance in the fashion supply chain. It integrates **database design, data modeling, and SQL analytics** to provide insights into production, materials, and environmental impact.

The goal is to improve transparency in the fashion industry and support data-driven decision-making for sustainable practices.

---

## 🎯 Key Features

- End-to-end **database design (ER modeling → schema → queries)**
- Analysis of **sustainability practices and supply chain operations**
- Evaluation of **production efficiency, inventory, and return behavior**
- Identification of **ethical and environmentally friendly companies**

---

## 🧱 Database Design & Data Modeling

The database is designed using **MySQL Workbench (EER Model)** and includes:

### Core Entities (8 Tables)
- Company
- Product
- Material
- Material_in_Product
- Factory
- Production
- Sustainability_Practice
- Sustainability_Policy

### Key Design Highlights
- **Many-to-Many relationships**
  - Product ↔ Material  
  - Company ↔ Sustainability Practices  

- **Ternary relationship**
  - Company ↔ Product ↔ Factory  

- **Data integrity enforcement**
  - Trigger to validate material percentage ≤ 100  

👉 Full ER model is included in `.mwb` file (MySQL Workbench)

(See report for schema explanation: :contentReference[oaicite:0]{index=0})

---

## 💻 SQL & Engineering Features

- Complex **multi-table JOIN queries**
- **Subqueries** for benchmarking and comparisons
- **Stored Procedures** for reusable analytics
- **Triggers** for data validation
- Aggregations for business metrics (inventory, return rate, emissions)

---

## 🔍 Business Use Cases & Analysis

### 1. Sustainable Product Identification
- Identify companies using **GOTS-certified materials**
- Filter **fair trade certified products**

### 2. Ethical Manufacturing Evaluation
- Analyze factories with:
  - High safety ratings  
  - Above-average wages  

### 3. Sustainability Practice Analysis
- Retrieve sustainability policies adopted by companies  
- Analyze companies implementing specific practices  

### 4. Supply Chain Transparency
- Track material sourcing and packaging sustainability  
- Identify factories producing eco-friendly products  

### 5. Environmental Impact Analysis
- Calculate **average emissions per product sold**
- Compare environmental efficiency across companies  

### 6. Operational Performance Metrics
- Inventory estimation (unsold + returned products)
- Product return rate analysis

(All queries implemented in SQL scripts: :contentReference[oaicite:1]{index=1})

---

## 📊 Key Insights

- Identified companies with **highest sustainability ratings**
- Revealed **inventory inefficiencies and return patterns**
- Highlighted trade-offs between **fast fashion and sustainability**
- Enabled **data-driven recommendations** for supply chain optimization

---

## 🛠 Tech Stack

- **SQL (MySQL)**
- MySQL Workbench (EER Modeling)
- Relational Database Design
- Data Modeling & Analytics

---

## ⚠️ Limitations

- Uses mock data (not fully reflective of real-world complexity)
- Some metrics depend on data completeness
- Factory data simplified to city-level representation :contentReference[oaicite:2]{index=2}  

---

## 🚀 Future Improvements

- Integrate real-world datasets
- Add ETL pipelines for automated data ingestion
- Build dashboards (Tableau / Power BI)
- Extend to machine learning (e.g., demand forecasting, churn prediction)

---

## ⭐ Highlights

✔ End-to-end system: **data modeling + database + analytics**  
✔ Strong SQL & relational design skills  
✔ Business-oriented analysis (not just technical queries)  
✔ Real-world sustainability application  



