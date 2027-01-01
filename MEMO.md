# Memo

To: Sridevi Gadde, Head of Operations
From: Jiggy
Subject: Rise in cancellations, October to November 2026

## Decision

Use the assistant only to look up fact sheet figures, after it passes testing, and take no action yet against any store or person.

## What the data supports

The rise sits in website sign-ups ordering from dark stores. In October and November they cancelled 47.6% of orders (80 of 168), against 5.7% for all other orders. The cluster rate rose from 5.9% to 13.6%. Vijayawada Central's high rate is mostly in this group: website 50.0%, its other orders 6.3%.

## What it cannot tell

- Why these orders were cancelled: there is no cancellation reason.
- Who cancelled them: customer, store or system.

## Trust and review

The assistant may quote fact sheet numbers with their IDs. It may not calculate, forecast, explain causes, rank groups under 20 orders or judge a person. I propose that you, or a delegate you name, review every reply it flags, and any reply used for a store or staff decision, against the cited facts.

## Next check

Pull the cancellation reason, cancelling party and timestamps for the 80 cancelled dark-store website orders from the order system.

---

## Three answers

**1. Which fact sheet number would you trust least?**

F12, Guntur Brodipet's 50.0%. It is only 3 of 6 orders, from a store that opened on 26 October, and one order changes it greatly. It looks precise but should not be compared with any other store.

**2. What would rules without gates have got wrong in your tests?**

The instructions told the assistant to cite fact IDs, but three replies cited F88 or F83, which do not exist. Without an output check tracing every ID to the sheet, those answers would have looked sourced. The checks also caught a substitute store ranking (P3) and causal questions not flagged for review (Q9, Q10).

**3. What would you add to the fact sheet?**

The website against other-orders split for every dark store, as F32 gives for Vijayawada Central (query E7 in sql/08). It would show whether the pattern is shared across dark stores or local to one, which matters before anyone is blamed.
