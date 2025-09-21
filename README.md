# 🍽️ Product Dissection - Zomato Analysis

---

## 📝 Summary
 A database design and analysis project that dissects Zomato’s business model, builds an ER schema, and implements SQL queries to analyze core functionalities.

---

## 📖 Overview
- Zomato is one of the leading food delivery and restaurant discovery platforms.  
- This project focuses on analyzing its **business model** and **data flow** by designing a relational database that represents its key features.  
- The goal is to understand how real-world problems solved by Zomato can be modeled in a structured database system.

---


## ❓ Problem Statement
- How can Zomato’s **users, restaurants, menu, orders, riders, payments, and reviews** be represented in a relational schema?  
- How can SQL queries generate insights about customer preferences, restaurant performance, and order trends?  
- How can an ER diagram ensure **clear entity relationships** in the system?

---

## 📂 Project Structure
product-dissection-zomato-analysis/
├── ER_Diagram/
│ └── ER_Diagram.png # Entity-Relationship Diagram
├── Project_report/
│ └── Product_Dissection_Zomato_Analysis.docx # Full project documentation
├── SQL_Script/
│ └── Database_Script.sql # SQL implementation (schema + queries)
└── README.md # Project overview

---

## 📑 Project Report
The detailed documentation (`Project_report/Product_Dissection_Zomato_Analysis.docx`) covers:
- **Project Description** – Objective and scope of the project  
- **Zomato Overview** – Business model and core functions  
- **Real-world Problems Solved** – How Zomato addresses user & restaurant challenges  
- **Database Schema Design** – Based on top features of Zomato  
- **Schema Description** – Entities, attributes, keys, and constraints  
- **Entity Relationships** – Explanation of one-to-many & many-to-many mappings  
- **ER Diagram** – Visual representation of the schema  

---

## 🗄️ Database Schema
The database includes the following entities:
- **Users** – Customer details (name, email, phone, etc.)  
- **Restaurants** – Restaurant info (name, cuisine type, rating, address, timings)  
- **Menu** – Menu items offered by restaurants  
- **Orders & Order_Items** – Track user orders and items in each order  
- **Riders** – Delivery partner information  
- **Payments** – Order payment details and methods  
- **Reviews** – Customer feedback with ratings and comments  

All entities are linked using **primary keys, foreign keys, and constraints** to maintain relational integrity.  

---

## 🛠️ Methods
- Designed normalized relational schema with **primary/foreign keys**.  
- Created **ER diagram** to visualize entity relationships.  
- Implemented **SQL scripts** for schema creation and queries.  

---

## 🔗 ER Diagram
![ER_Diagram](ER_Diagram/ER_Diagram.png)

---

## ⚙️ Tools and Technologies
- **PostgreSQL/pgAdmin** → Database creation, SQL queries & Entity-Relationship Diagram  
- **MS Word** → Documentation & report writing  

---

## 📊 Conclusion

- The schema separates core entities (users, restaurants, menu, orders, riders, reviews, payments).  
- Normalized relationships ensure no redundancy and maintain integrity.  
- ENUMs and timestamps provide consistency and tracking.  
- Supports scalability and data integrity through keys and constraints.  

---

## ▶️ How to Run This Project
1. Clone this repository  
2. Open `Database_Script.sql` in **PostgreSQL/pgAdmin**  
3. Execute the script to create schema and insert sample data  
4. Run queries to generate insights  

---

👤 Author

Name- Priyank Shrivastava
📧 Email: priyankshrivastava5678@gmail.com