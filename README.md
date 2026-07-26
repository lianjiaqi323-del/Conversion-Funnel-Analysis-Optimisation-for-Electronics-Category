# Conversion Funnel Analysis & Optimisation for Electronics Category

An end-to-end SQL analytics project that diagnoses customer drop-off across the **Awareness -> Interest -> Purchase -> Loyalty (AIPL)** funnel and translates the findings into practical growth experiments.

## Business problem

An e-commerce business wanted to understand why high browsing activity was not translating into sufficient product interest and purchases. The analysis focuses on the electronics-related category while using the wider marketplace as a benchmark.

The project answers four questions:

1. Where is the largest conversion loss?
2. Which customer, product and acquisition segments underperform?
3. Which interventions should be prioritised?
4. How should uplift be measured without damaging downstream behaviour?

## Portfolio highlights

- Modelled **97,588 cleaned behavioural events** from **961 anonymised users** with MySQL.
- Built an AIPL funnel from product views, wishlist/cart actions, purchases and repeat purchases.
- Identified **Awareness -> Interest** as the principal bottleneck: **9.15% conversion** and **90.85% drop-off**.
- Diagnosed performance by channel, user segment, product attributes, time and category.
- Designed interventions covering personalised recommendations, cart-abandonment recovery and tiered loyalty incentives.
- Defined an A/B testing framework using **Interest Conversion Rate** as the primary metric, **Purchase Conversion Rate** as a secondary metric and **Bounce Rate** as a guardrail.
- Recorded a **+1.76 percentage-point lift** in the primary metric, with secondary metrics improving and guardrails remaining stable.

## Funnel results

| Stage transition | Starting events | Next-stage events | Conversion | Drop-off |
|---|---:|---:|---:|---:|
| Awareness -> Interest | 87,441 | 8,004 | 9.15% | 90.85% |
| Interest -> Purchase | 8,004 | 1,844 | 23.04% | 76.96% |
| Purchase -> Loyalty | 1,844 | 1,187 | 64.37% | 35.63% |

The first transition is the highest-priority optimisation opportunity. It combines the largest absolute loss with the clearest scope for improving product discovery, recommendations and merchandising.

## Analytical workflow

```text
Raw event logs
    -> quality checks and date filtering
    -> event-to-AIPL mapping
    -> funnel and drop-off measurement
    -> customer, channel and product diagnostics
    -> RFM-style customer segmentation
    -> intervention design
    -> A/B test specification and evaluation
```

## Key findings

### Customer behaviour

- 958 of 961 users viewed a product, 821 expressed interest and 657 purchased.
- 416 of 657 purchasers became repeat purchasers, a **63.32% repurchase-user rate**.
- Average repeat-purchase interval was **2.35 days** within the observed period.

### Channel diagnosis

- `share_card` generated high traffic but below-benchmark Awareness-to-Interest conversion.
- `official_account` combined high traffic with the strongest Awareness-to-Interest rate among major channels.
- `offline_qr` and `wechat_search` were low-traffic, low-conversion channels and require landing-page or targeting review.

### Product and category diagnosis

- Products were compared by price band, lifecycle status and category group.
- The electronics-related `digital_accessory` group achieved **8.84% Awareness-to-Interest** and **25.11% Interest-to-Purchase** conversion.
- High-view, low-interest and high-interest, low-purchase products were flagged for separate merchandising actions.

## Recommended actions

1. **Improve product discovery:** personalised ranking, recommendation modules and clearer product-value messaging.
2. **Recover high-intent users:** timed reminders for wishlist and cart users, with frequency caps.
3. **Optimise channels:** replicate strong official-account landing patterns and retarget weak high-traffic sources.
4. **Strengthen loyalty:** tier benefits by recency and frequency, prioritising high-value and at-risk users.
5. **Validate incrementality:** randomise at user level, monitor sample ratio mismatch and evaluate primary, secondary and guardrail metrics.

## Repository structure

```text
.
|-- docs/
|   |-- data_dictionary.md
|   `-- methodology.md
|-- results/
|   |-- channel_summary.csv
|   `-- funnel_summary.csv
|-- sql/
|   |-- 00_schema.sql
|   |-- 01_data_quality.sql
|   |-- 02_funnel_analysis.sql
|   |-- 03_customer_segmentation.sql
|   |-- 04_channel_product_diagnostics.sql
|   `-- 05_ab_test_framework.sql
`-- README.md
```

## How to run

Requirements: MySQL 8.0+ and four source tables matching the data dictionary.

```bash
mysql -u <user> -p <database> < sql/00_schema.sql
mysql -u <user> -p <database> < sql/01_data_quality.sql
mysql -u <user> -p <database> < sql/02_funnel_analysis.sql
mysql -u <user> -p <database> < sql/03_customer_segmentation.sql
mysql -u <user> -p <database> < sql/04_channel_product_diagnostics.sql
mysql -u <user> -p <database> < sql/05_ab_test_framework.sql
```

## Data confidentiality

The analysis was developed from an **anonymised corporate e-commerce dataset**. The company name and event-level source data are intentionally excluded. IDs in the original analytical environment were already de-identified; only schemas, reusable SQL and non-identifying aggregate results are published here.

The dates in the analytical dataset were shifted and should not be interpreted as the company's actual operating period.

## Notes

- Funnel counts are event-based to preserve the project's original AIPL definition.
- The repository is a cleaned portfolio version of the analysis and does not claim to reproduce confidential source data.
- The A/B test section documents the experiment design and reported outcome; row-level assignment and exposure logs are not published.

