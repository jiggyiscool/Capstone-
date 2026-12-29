# Framing

## Question

Between Period 1 (1 Aug to 30 Sep 2026) and Period 2 (1 Oct to 30 Nov 2026), in which stores, sign-up channels and store types did the cancellation rate rise, and by how many points?

## Hypotheses

Groups under 20 orders in a period are reported but never ranked.

| # | Hypothesis | Columns | Test |
|---|---|---|---|
| H1 | The rise sits in Vijayawada Central (Store operations) | store_code, store_name, status, order_date | Compare each reliable store's rate in both periods (sql/02). Supported only if the rise is largely confined to this store |
| H2 | App customers cancel more in Period 2 (Marketing) | sign_up_channel, status, order_date | Compare rates by channel and period (sql/03). Supported if app rose and accounts for most of the rise |
| H3 | Guntur Brodipet is the worst store (Finance) | store_code, status, order_date | Check its order count against 20 before ranking it (sql/02) |
| H4 | The rise sits in one store type and channel combination | store_type, sign_up_channel, status, order_date | Compare the combinations across periods, then recompute Period 2 without any that stands out (sql/04) |
| H5 | Customers cancelled because of the new offers | Cannot be tested | The data has no offer field, offer date or cancellation reason |
