# Methodology

## Funnel definition

| AIPL stage | Observable behaviour |
|---|---|
| Awareness | Product view |
| Interest | Wishlist addition or cart addition |
| Purchase | First submitted order by a user |
| Loyalty | Second and subsequent submitted orders by the same user |

The project retains event-based stage counts to match the original analysis. User-based funnel rates can be added as a sensitivity check.

## Diagnostic dimensions

- Time: date, hour and weekday
- Customer: acquisition channel, visitor type, city tier and behavioural segment
- Product: price band, lifecycle status and category
- Loyalty: purchaser rate, repeat-purchaser rate and repurchase interval

## Experiment design

- **Unit of randomisation:** user
- **Treatment:** improved recommendations, merchandising or targeted reminder
- **Primary metric:** users with wishlist/cart action divided by users with product view
- **Secondary metric:** purchasers divided by interested users
- **Guardrail:** bounced sessions divided by eligible sessions
- **Quality checks:** sample ratio mismatch, pre-treatment balance and duplicate exposure
- **Decision rule:** evaluate confidence intervals and practical significance, not only p-values

The reported result is a 1.76 percentage-point primary-metric lift with improved secondary metrics and stable guardrails.

