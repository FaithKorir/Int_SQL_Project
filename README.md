# Intermediate SQL -Sales Analysis

## Overview

Analysis of customer behaviour, retention, and lifetime value of ecommerce company to improve customer retention and maximize revenue.

## Business Questions

1. **Customer Segmentation:** Who are the most valuable customers?
2. **Cohort Analysis:** How do different groups generate revenue ?
3. **Retention Analysis:** How hasn't purchased recently?

## Analysis Approach

### 1. Customer Segmentation

- Calculates the customer's lifetime revenue to the business
- Differentitae the high value, mid-value and low value customers based of there total lifetime revenue

### Query: [1_customer_segmentation.sql](/1_customer_segmentation.sql)

## Visualization

![Customer_ltv_distribution_segment](/images/Customer_ltv_distribution_segment.png)
**Key Findings:**

**1. High-Value Customers Drive the Business**

- Only 25% of customers generate 65.6% of total customer lifetime value.
- The average LTV of a high-value customer (10,946) is:
  - 4 times higher than a medium-value customer.
  - 31 times higher than a low-value customer.

**2. Medium-Value Customers Represent the Largest Growth Opportunity**

- They make up 50% of the customer base but contribute only 32.3% of total LTV.
- Even a small increase in their spending or retention could significantly increase overall revenue.

  **3. Low-Value Customers Contribute Very Little Revenue**

- Despite representing 25% of customers, they contribute only 2.1% of total LTV.
- The average LTV is extremely low (351), suggesting limited engagement or short customer lifespan.

**4. Revenue is Highly Concentrated**

- Nearly two-thirds of all customer value comes from one-quarter of customers.
- The business is heavily dependent on its high-value segment.

**Business Insights:**

- Retain High-Value Customers at All Costs
- Move Medium-Value Customers Up the Ladder
- Optimize Spending on Low-Value Customers
- Monitor Customer Migration Between Segments

### 2. Retention Analysis

- Analysis shows customer retention performance by acquisition year. Across all cohorts, approximately 90–92% of customers have churned, while only 8–10% remain active
- The pattern is remarkably consistent, suggesting that churn is a systemic issue rather than one limited to specific cohorts.

### Query: [3_rentention_analysis.sql](/3_rentention_analysis.sql)

## Visualization

![Rentention_Analysis Image](/images/Customer%20Status%20Distribution.png)
![Rentention_Analysis Image](/images/Customer%20Retention%20by%20Cohort%20Year.png)

**Key Findings:**

- Retention Rate is Consistently Low
- 2022 Had the Largest Customer Acquisition
- Growth in Acquisition Does Not Translate to Growth in Retention.

**Business Insights:**

- The consistency of churn across cohorts suggests customers are likely leaving early in their lifecycle.
  - Improve onboarding journeys.
  - Increase customer engagement immediately after first purchase.

- Analyze the 2022 Cohort
- Shift Focus from Acquisition to Retention
- Build a Churn Prediction Model.

## Strategic Recommendations

- Shift Investment from Acquisition to Retention
- Focus on the First 3–6 Months of the Customer Journey
- Launch Customer Win-Back Campaigns

## Technical Details

**Database:** PostgreSQL

**Analysis tools:** PostgreSQL, DBeaver, pgAdmin

**Visualization:** ChatGPT
