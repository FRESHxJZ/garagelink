# GarageLink HEART measurement plan

[HEART planning template](https://docs.google.com/presentation/d/12Dx8TaXJJ3nIQOX73wU_5l21bSfiw_wlEPQSzQq9IQk/template/preview)

For each report, identify the build, date range, data source and sample size. Keep beta survey responses separate from in-app feedback. Report missing data as unavailable.

| Goal | Metric | Calculation or source |
| --- | --- | --- |
| Happiness | Net Promoter Score | 100 × (ratings of 9–10 minus ratings of 0–6) / all valid 0–10 ratings, including 7–8. Use counts. |
| Happiness | Survey reviews | Group comments by theme and count respondents per theme. |
| Engagement | Feedback responses | Count submissions in `survey_responses` during the reporting period. |
| Engagement | AI chatbot use | Count chatbot sessions only if instrumented. Exclude buyer and seller messages. |
| Engagement | Time in app | Divide total engagement time by active users in Analytics. |
| Engagement | Search click-through rate | Divide searches with a result click by searches displaying results. Requires both events. |
| Adoption | Download rate | Divide store acquisitions by store listing visitors using the same reporting period. |
| Adoption | Signup rate | Divide new users who register by new users who first open the app. |
| Retention | Return rate | Divide first-time users active again on day seven by the original cohort with seven days of follow-up. |
| Retention | Daily active users | Count distinct active users each day. |
| Retention | Community visitors | Count distinct visitors only if a Community screen is tracked. |
| Task success | Reviews | Count reviews that mention a successful or failed task. |
| Task success | Seller ratings | Report the mean and number of ratings when collected. |
| Task success | Sales | Count confirmed transactions separately from listings marked Sold. |
| Task success | Discovery channels | Group survey answers by how respondents found GarageLink. |
| Task success | Posts and listings | Count new `partListings` by `createdAt`. Report community posts separately if available. |

## Coverage

The export includes listing and feedback records. It has no dedicated models for chatbot sessions, community posts, seller ratings or payment receipts. Verify external data sources before reporting those metrics.
