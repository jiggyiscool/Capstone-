# Cleaning log

Source: orders_raw.csv, imported as UTF-8 with every column as text. Columns A to I are the raw fields; J onwards are formulas.

## Issue log

Repeated rows are counted on all rows. Every other issue is counted after duplicates are removed.

|Issue|Count|Fix|
|---|---|---|
|Repeated order_id|21|Keep the first row (J)|
|City spelling or spaces|267|Trim and map (K)|
|Status spelling, case or spaces|249|Trim, lower case, canceled to cancelled (L)|
|order_date not YYYY-MM-DD|449|Convert (N)|
|delivery_date not YYYY-MM-DD|405|Convert (O)|
|order_value with rupee sign|357|Strip (M)|
|order_value with commas|192|Strip (M)|
|order_value blank|6|Quarantine (Q)|
|order_value negative|5|Quarantine (Q)|
|order_value above 100,000|2|Quarantine (Q)|
|Rating outside 1 to 5|9|Blank the rating, keep the order (P)|
|customer_id blank|54|Not an error: unregistered buyer. Kept|

An order can have more than one issue, so these counts do not add up to a row total.

## Formulas (row 2, filled down)

J dup_flag

```
=IF(COUNTIF($A$2:A2,A2)>1,"duplicate","keep")
```

K city_clean

```
=IF(LEFT(LOWER(TRIM(D2)),3)="hyd","Hyderabad",IF(LOWER(TRIM(D2))="vizag","Visakhapatnam",PROPER(TRIM(D2))))
```

L status_clean

```
=IF(LOWER(TRIM(G2))="canceled","cancelled",LOWER(TRIM(G2)))
```

M value_clean

```
=IFERROR(VALUE(SUBSTITUTE(SUBSTITUTE(F2,"₹",""),",","")),"")
```

N order_date_clean

```
=IF(E2="","",IF(MID(E2,5,1)="-",E2,RIGHT(E2,4)&"-"&IF(MID(E2,3,1)="/",MID(E2,4,2),TEXT((SEARCH(MID(E2,4,3),"JanFebMarAprMayJunJulAugSepOctNovDec")+2)/3,"00"))&"-"&LEFT(E2,2)))
```

O delivery_date_clean

```
=IF(H2="","",IF(MID(H2,5,1)="-",H2,RIGHT(H2,4)&"-"&IF(MID(H2,3,1)="/",MID(H2,4,2),TEXT((SEARCH(MID(H2,4,3),"JanFebMarAprMayJunJulAugSepOctNovDec")+2)/3,"00"))&"-"&LEFT(H2,2)))
```

P rating_clean

```
=IF(I2="","",IF(AND(VALUE(I2)>=1,VALUE(I2)<=5),VALUE(I2),""))
```

Q row_flag

```
=IF(J2="duplicate","duplicate",IF(M2="","blank",IF(M2<0,"negative",IF(M2>100000,"above 100000","keep"))))
```

## City mapping

Quotes show trailing spaces.

|Raw spelling|Clean city|Orders|
|---|---|---|
|"Guntur"|Guntur|6|
|"HYDERABAD"|Hyderabad|32|
|"Hyd"|Hyderabad|16|
|"Hyderabad"|Hyderabad|531|
|"Hyderabad "|Hyderabad|29|
|"Hyderbad"|Hyderabad|20|
|"VIJAYAWADA"|Vijayawada|19|
|"VISAKHAPATNAM"|Visakhapatnam|21|
|"Vijayawada"|Vijayawada|335|
|"Vijayawada "|Vijayawada|17|
|"Visakhapatnam"|Visakhapatnam|461|
|"Visakhapatnam "|Visakhapatnam|25|
|"Vizag"|Visakhapatnam|29|
|"hyderabad"|Hyderabad|23|
|"vijayawada "|Vijayawada|17|
|"visakhapatnam"|Visakhapatnam|19|

## Quarantine table

|order_id|Raw order_value|Reason|
|---|---|---|
|21588|-1150|negative|
|21589|-420|negative|
|21590|-2300|negative|
|21591|-760|negative|
|21592|-980|negative|
|21593|9900000|above 100000|
|21594|9900000|above 100000|
|21595|(blank)|blank|
|21596|(blank)|blank|
|21597|(blank)|blank|
|21598|(blank)|blank|
|21599|(blank)|blank|
|21600|(blank)|blank|

## Validation row

Before is all raw rows; after is rows flagged keep. COUNTA is on raw order_value (F). COUNT, negatives and blanks are on value_clean (M), because COUNT on a text column returns 0.

|Stage|COUNT|COUNTA|Negatives|Blanks|Duplicates|
|---|---|---|---|---|---|
|Before|1615|1615|5|6|21|
|After|1587|1587|0|0|0|

```
Before: =COUNT(M2:M1622)  =COUNTA(F2:F1622)  =COUNTIF(M2:M1622,"<0")  =SUMPRODUCT(--(F2:F1622=""))  =COUNTIF(J2:J1622,"duplicate")
After:  =COUNTIFS(Q2:Q1622,"keep",M2:M1622,">=0")  =COUNTIF(Q2:Q1622,"keep")  =COUNTIFS(Q2:Q1622,"keep",M2:M1622,"<0")
```

## Raw count reconciliation

1621 raw rows - 21 duplicates - 13 quarantined = 1587 clean rows. ops.db holds 1587 orders.

## Control totals (all clean orders)

|Measure|All|Period 1|Period 2|
|---|---|---|---|
|Orders|1587|700|887|
|Delivered|1425|659|766|
|Cancelled|162|41|121|
|Cancellation rate %|10.2|5.9|13.6|
|Value lost INR|133486|34250|99236|
|Delivered revenue INR|1249809|571318|678491|

Mean order value: INR 871.64. Median order value: INR 596.

```
Orders:            =COUNTIF(Q2:Q1622,"keep")
Cancelled:         =COUNTIFS(Q2:Q1622,"keep",L2:L1622,"cancelled")
Delivered revenue: =SUMIFS(M2:M1622,Q2:Q1622,"keep",L2:L1622,"delivered")
Value lost:        =SUMIFS(M2:M1622,Q2:Q1622,"keep",L2:L1622,"cancelled")
Period (col R):    =IF(N2<"2026-10-01",1,2)   (filled down)
Period 1 orders:   =COUNTIFS(Q2:Q1622,"keep",R2:R1622,1)   (add R2:R1622,1 or 2 to the totals above)
Mean:              =AVERAGEIF(Q2:Q1622,"keep",M2:M1622)
Median:            =MEDIAN(IF(Q2:Q1622="keep",M2:M1622))   (array formula)
```

## City by status pivot

|City|cancelled|delivered|Total|
|---|---|---|---|
|Guntur|3|3|6|
|Hyderabad|68|575|643|
|Vijayawada|41|346|387|
|Visakhapatnam|50|501|551|
|Total|162|1425|1587|

Warangal has no orders, so it does not appear.
