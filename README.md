# SQL User Behavior Analysis

## Project Overview

This project uses SQL to analyze user behavior, product engagement, and returning users for a fictional technology company.

The goal is to understand how users interact with a product, which features they use most, and how user activity differs across countries and devices.

## Tools Used

- SQL (SQLite)
- DB Browser for SQLite
- GitHub
- Data Analysis
- Common Table Expressions (CTEs)
- JOINs and Subqueries

## Dataset

The project uses two sample datasets:

- **users.csv:** Contains user information, including country, device, and signup date.
- **events.csv:** Contains user activity, including logins, feature usage, and event dates.

Dataset size:
- 20 users
- 56 recorded events

## SQL Skills Demonstrated

- SELECT, WHERE, and ORDER BY
- COUNT, SUM, and AVG
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- Subqueries
- CASE WHEN statements
- Common Table Expressions (CTEs)
- Aggregate functions
- Percentage calculations

## Key Findings

### User Activity
- 20 total users generated 56 recorded events.
- The average user generated 2.8 events.
- The United States accounted for 36 events.
- Desktop users averaged 3.0 events per user, compared with 2.67 on mobile.

### Feature Engagement
- Dashboard was the most-used feature, with 11 recorded uses.
- Reports had 6 uses.
- Analytics had 5 uses.
- Only 39.3% of recorded events were feature uses; the remaining 60.7% were logins.

### Returning Users
- 13 out of 20 users logged in more than once.
- The returning user rate was 65%.
- Returning users averaged 1.23 feature uses per user.
- Non-returning users averaged 0.86 feature uses per user.

## Business Insights and Recommendations

1. **Improve Feature Discovery:** Since most recorded events were logins rather than feature uses, the company could improve onboarding and make product features easier to discover.

2. **Improve Analytics Engagement:** Analytics had the fewest recorded uses. The company could test clearer navigation or better onboarding to encourage more users to explore it.

3. **Study Returning Users:** Returning users averaged more feature uses per person. The company could investigate which experiences encourage users to come back.

4. **Review Mobile Engagement:** Desktop users had slightly higher average activity than mobile users. The company could investigate whether the mobile experience has usability issues.

## Project Files

- `data/` — Sample user and event datasets.
- `sql/` — SQL queries used for the analysis.
- `README.md` — Project overview, findings, and recommendations.

## Project Status

**Completed:** Dataset creation, SQL analysis, user engagement analysis, and business insights.

## Limitations

This project uses a small fictional dataset of 20 users and 56 events. The findings are descriptive examples and should not be treated as conclusions about a real product. A larger dataset and longer observation period would be needed to measure long-term retention and confirm these patterns.
