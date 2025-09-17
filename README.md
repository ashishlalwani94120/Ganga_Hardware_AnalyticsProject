# 🛠️ Ganga Hardware Supply Chain Analytics

## 📌 Project Overview
This project analyzes sales, logistics, and inventory performance for **Ganga Hardware**, a regional hardware supplier.  
Instead of using demo datasets, I created a realistic dataset inspired by real business challenges observed while working with a family-run hardware business. The goal is to clean messy data, extract business insights using **SQL**, and present findings through an interactive **Power BI** dashboard.

---

## ⚡ Key Problems Addressed
- **Stockouts** causing lost sales  
- **Delivery delays** increasing customer complaints  
- **Rising return rates** due to wrong/defective items  
- **Unclear regional demand** leading to overstocking/understocking

---

## 🧹 Data Preparation
**Dataset Columns**
- `Order_Date`, `Order_ID`, `Customer_ID`, `Customer_Type`  
- `Region`, `Product_Category`, `Quantity_Ordered`, `Unit_Price`  
- `Order_Value` (= Quantity × Unit Price)  
- `Delivery_Status`, `Delivery_Days`  
- `Return_Flag`, `Return_Reason`  
- `Salesperson_ID`, `Payment_Method`, `Payment_Status`

**Messy Data Issues Simulated**
- Duplicate `Order_ID`s  
- Missing or negative `Delivery_Days`  
- Zero/negative `Quantity_Ordered` values  
- Inconsistent `Region` spellings (e.g., 'Delhi', 'DL', 'delhi')  
- Missing `Return_Reason` where `Return_Flag = 'Yes'`  

**Cleaning Tools**
- SQL queries for data validation and KPIs  
- Pandas (Python) for optional checks

---

## 📊 SQL Analysis — Key Queries

### Q1. Retrieve all delivered orders
```sql
SELECT * 
FROM Orders
WHERE Delivery_Status = 'Delivered';
Q2. Average order value per region
SELECT Region, ROUND(AVG(Order_Value),2) AS Avg_Order_Value, COUNT(*) AS Orders_Count
FROM Orders
GROUP BY Region
ORDER BY Avg_Order_Value DESC;
Q3. Top 5 products by total sales
SELECT Product_Category, SUM(Order_Value) AS Total_Sales
FROM Orders
GROUP BY Product_Category
ORDER BY Total_Sales DESC
LIMIT 5;
Q4. Calculate the percentage of cancelled orders
SELECT (SUM(CASE WHEN Delivery_Status = 'Cancelled' THEN 1 ELSE 0 END) * 100.0) / COUNT(*) AS Cancelled_Percentage
FROM Orders;
Q5. Find the number of orders with missing payment status
SELECT COUNT(*) AS Missing_Payment_Status
FROM Orders
WHERE Payment_Status IS NULL OR TRIM(Payment_Status) = '';
Q6. Max & Min delivery days for Hydraulic Pipes
SELECT MAX(Delivery_Days), MIN(Delivery_Days)
FROM Orders
WHERE Product_Category = 'Hydraulic Pipe';
Q7. List all orders where payment method was UPI but payment status is Pending
SELECT * 
FROM Orders
WHERE Payment_Method = 'UPI' AND Payment_Status = 'Pending';
Q8. Total revenue by customer type
SELECT Customer_Type, SUM(Order_Value) AS Total_Revenue
FROM Orders
GROUP BY Customer_Type;
Q9. Identify duplicate orders
SELECT Customer_ID, Product_Category, Order_Date, COUNT(*)
FROM Orders
GROUP BY Customer_ID, Product_Category, Order_Date
HAVING COUNT(*) > 1;
Q10. Calculate return rate per product category
SELECT Product_Category,
       SUM(CASE WHEN Return_Flag = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS Return_Rate
FROM Orders
GROUP BY Product_Category;


📈 Power BI Dashboard (Suggested Visuals)

Sales Revenue by Region (bar/map)

Top 5 Products by Sales Value

Customer Type Contribution (Retailer vs Wholesaler vs Contractor)

Delivery Performance (average delivery days per region)

Cancelled Orders Breakdown by Reason

Revenue by Payment Method

Return Analysis (Return Rate per Product)

Salesperson Performance

Order Status Distribution (Delivered vs In Transit vs Cancelled vs Delayed)

📑 Key Insights

Wholesalers contribute ~45% of total revenue but place fewer, larger orders.

Retailers contribute ~30% with higher order frequency and lower average order value.

Certain regions (e.g., Delhi) show higher delivery delays and cancellations.

Hydraulic Pipes and Belts showed comparatively higher return rates.

UPI has faster payment cycles but contains pending transactions that need reconciliation.

🚀 Recommendations

Prioritize stock allocation to high-demand regions and top-selling SKUs.

Strengthen vendor quality checks to reduce defective items and returns.

Improve logistics partners and SLAs in delay-prone regions.

Automate payment reminders and reconciliation for pending UPI/Credit transactions.

Use targeted marketing in underperforming regions to balance demand.

👤 Author

Ashish Lalwani
Aspiring Data Analyst | MBA (Marketing & Business Analytics)
LinkedIn: [www.linkedin.com/in/ashish-lalwani-a12348220]
Email: Ashish.lalwani@universalai.in