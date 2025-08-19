
# 🍔 Noon Food Delivery Analytics – Dubai Launch

This repository contains a series of **SQL case studies and queries** designed to analyze the performance of the **newly launched food delivery application by Noon in Dubai**.  
The dataset represents order transactions, promotions, cuisines, and customer acquisition trends for the platform.  

---

## 📊 Project Objective
The goal of this project is to measure the **early performance of the Noon food delivery app** after its launch.  
We aim to uncover insights around:
- Customer acquisition (organic vs. promo-driven)
- Retention and churn patterns
- Restaurant performance by cuisine type
- Promotion effectiveness
- Growth triggers based on customer ordering behavior

---

## 🛠️ Tech Stack
- **SQL (MySQL)** – For data exploration and analysis  
- **CTEs & Window Functions** – To solve complex analytical questions  
- **GitHub** – For collaboration and version control  

---

## 📂 Repository Contents
The repo includes the following SQL problems and solutions:

1. **Top 3 Restaurants by Cuisine**  
   - Rank restaurants within each cuisine type by order count.  

2. **Daily New Customer Count**  
   - Track how many new customers are being acquired each day.  

3. **Single-Order Customers in Jan 2025**  
   - Identify customers who joined in Jan 2025 but placed only one order.  

4. **Churn Analysis**  
   - List customers who were acquired via promo codes but haven’t ordered in the last 7 days.  

5. **Growth Trigger – Every 3rd Order**  
   - Identify customers eligible for personalized messages after every 3rd order.  

6. **Promo-Only Customers**  
   - Find customers who placed all their orders using promo codes.  

7. **Organic Acquisition Percentage (Jan 2025)**  
   - What % of customers joined without using a promo code?  

---

## 🧪 Sample Schema
```sql
CREATE TABLE orders (
    Order_id VARCHAR(20),
    Customer_code VARCHAR(20),
    Placed_at DATETIME,
    Restaurant_id VARCHAR(10),
    Cuisine VARCHAR(20),
    Order_status VARCHAR(20),
    Promo_code_Name VARCHAR(20)
);
````

---

## 🚀 Key Insights

* **Promotions** played a significant role in initial acquisitions, but a portion of customers showed **organic adoption**.
* Some customers churned after the first month, especially those acquired via promo codes.
* A **“3rd-order trigger”** strategy can improve engagement and retention.
* Certain cuisines (like **Italian and Lebanese**) show higher order volumes compared to others.

---

## 📈 Why This Project Matters

For any food delivery startup, **customer acquisition vs. retention balance** is crucial.
This project highlights how data-driven insights can guide **growth teams, marketing strategies, and product optimizations** in the hyper-competitive food delivery market of Dubai.

---

## 🙏 Credits

Special thanks to **[Ankit Bansal]** for inspiring this case study and problem statements.

---

## 👤 Author

**Sachin B B**

* 📍 Data Enthusiast | SQL | Data Engineering | Analytics
* 💼 Open for collaborations and feedback


```
