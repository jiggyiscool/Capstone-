# Assumptions and decisions

| Choice | Turned down | Why |
|---|---|---|
| Keep the first row of a repeated order_id | Keep the last row | The repeated rows are identical, so the first is as good as any |
| Quarantine negative values | Treat them as positive | The data does not show what the correct value was |
| Keep orders with no customer_id | Drop them | They are real orders from unregistered buyers and belong in store and period totals |
| Compare stores against the unfiltered cluster rate | Use reliable stores only | The brief defines the cluster rate as the Period 2 rate over all orders |
| One fixed refusal sentence per guardrail | Let the assistant word its own refusals | Fixed wording can be checked line by line |
| Human review for a person, cause, blame, credit, store decision or small group, but not a plain listing (version 2) | Review every reply | Reviewing routine lookups adds work with little to check |
