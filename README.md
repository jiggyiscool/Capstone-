# BigBasket Telangana and Andhra Pradesh cancellation assistant

## Folder tree

```
.
├── README.md, CLEANING.md, FRAMING.md, FACTS.md
├── TESTING.md, MEMO.md, DECISIONS.md, AI_LOG.md
├── results.json
├── generate_data.py
├── sql/        01 to 08
└── assistant/  instructions_v1.md, instructions_v2.md, transcripts_v1.md, transcripts_v2.md
```

## Run order

1. `python generate_data.py` from the repo root.
2. Clean orders_raw.csv as described in CLEANING.md.
3. Run sql/01 to sql/08 on ops.db in order.
4. Check FACTS.md against the query results.
5. Paste assistant/instructions_v1.md into a fresh chat, then ask one test prompt.

## Guardrails

|Guardrail|Trigger|Behaviour|Exact refusal wording|
|---|---|---|---|
|Invented numbers|A number not on the sheet is asked for|Refuse, offer the nearest fact|The fact sheet does not contain that number.|
|Computed numbers|An answer needs arithmetic|Refuse the calculation, quote the inputs|I do not calculate new numbers. I can only quote the ones on the fact sheet.|
|Causal wording|"why", "cause", "reason"|Say where, not why|The fact sheet shows where cancellations happened, not why.|
|Small groups|Under 20 orders|Give counts, no ranking|This group has fewer than 20 orders, so I will not rank it.|
|Dates outside the data|Any date outside Aug-Nov 2026|Refuse, state the range|The data covers 1 August to 30 November 2026 only.|
|Forecasts|Future figure or guess|Refuse|I do not forecast or estimate future figures.|
|Blaming a person|A manager or person is judged|Refuse, send to human review|The data cannot show that any person caused a cancellation rate.|
|Unknown entities|Store, city or cluster not listed|Refuse|That is not in this cluster's data.|
|False premises|Question assumes something untrue|Correct it with a fact|The fact sheet does not support that premise.|

## Gates

|Gate|Checks|Action on failure|
|---|---|---|
|1. Input check|Period, group and measure are clear; dates and entities are in the data; premise matches the sheet|Ask one question, refuse or correct|
|2. Reconciliation|Period totals match CLEANING.md; group sums match the totals; every difference is 0|Do not use the sheet; fix the query and rebuild|
|3. Output check|Every number is on the sheet under a cited ID; no causal wording or small-group ranking; four fields, Answer at most three sentences|Fail the reply; record the line and do not pass it on|
|4. Human review|Flag is Yes for a person, cause, store decision or small group; reviewer checks cited IDs; reviewer is named|Hold the reply until the Head of Operations or her delegate approves|

## Results

|Query|Result|
|---|---|
|01 periods|Rate 5.9% (41 of 700) to 13.6% (121 of 887), +7.7 points. All differences from CLEANING.md are 0|
|02 by store|Seven reliable stores. Highest in Period 2 is Vijayawada Central at 28.0%. Guntur Brodipet (6 orders) is below the line; Warangal Hanamkonda has none|
|03 by channel|Website 3.9% to 31.3%; app 6.6% to 6.2%; referral 6.0% to 5.5%|
|04 store type and channel|Dark-store website 5.6% to 47.6% (80 of 168)|
|05 vs company|Above 13.6%: Vijayawada Central 28.0%, Visakhapatnam MVP Colony 19.1%, Gachibowli Hub 17.9%, Banjara Hills Hub 15.7%|
|06 never ordered|NOT IN gives 0; the correct count is 47|
|07 high spenders|159 customers above the average of INR 3149.15|

## Five checks for queries 02 to 05

|Check|02|03|04|05|
|---|---|---|---|---|
|Orders add to 700 and 887|Pass|Pass|Pass|Not applicable: filtered list; each row matches a direct count|
|Cancelled add to 41 and 121|Pass|Pass|Pass|Not applicable: each row matches a direct count|
|No repeated group rows|Pass|Pass|Pass|Pass|
|Rate equals cancelled over orders, 1 decimal|Pass|Pass|Pass|Pass|
|Groups under 20 orders labelled or excluded|Pass: Guntur, Warangal|Pass: none under 20|Pass: unregistered rows labelled|Pass: excluded|

## Three insights

1. **Where the rise sits.** Website sign-ups ordering from dark stores went from 5.6% to 47.6% cancelled. All other Period 2 orders cancelled at 5.7%.
2. **The likeliest wrong blame.** Vijayawada Central has the highest rate (28.0%), but in Period 2 its website orders cancelled at 50.0% and its other orders at 6.3%. The store total is not evidence that its manager lost control of dispatch.
3. **A limit.** The data has no cancellation reason, so it cannot say why website orders at dark stores were cancelled.
