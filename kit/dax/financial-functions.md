# DAX: financial functions

Where no limits are noted, a function works in calculated columns, calculated tables, measures and visual calculations. Each "Page" link opens the Microsoft page, with examples and full details.

### ACCRINT

Accrued interest for a security paying interest regularly.

```dax
ACCRINT(<issue>, <first_interest>, <settlement>, <rate>, <par>, <frequency>[, <basis>[, <calc_method>]])
```

**Example:**

```dax
ACCRINT(DATE(2025, 1, 1), DATE(2025, 7, 1), DATE(2025, 4, 1), 0.05, 1000, 2)
```

Result: `12.5`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/accrint-function-dax)

### ACCRINTM

Accrued interest for a security paying interest at maturity.

```dax
ACCRINTM(<issue>, <maturity>, <rate>, <par>[, <basis>])
```

**Example:**

```dax
ACCRINTM(DATE(2025, 1, 1), DATE(2025, 7, 1), 0.05, 1000)
```

Result: `25`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/accrintm-function-dax)

### AMORDEGRC

Depreciation per period under French accounting, with a coefficient based on asset life.

```dax
AMORDEGRC(<cost>, <date_purchased>, <first_period>, <salvage>, <period>, <rate>[, <basis>])
```

**Example:**

```dax
AMORDEGRC(2400, DATE(2025, 1, 1), DATE(2025, 12, 31), 300, 1, 0.15)
```

Result: `563`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/amordegrc-function-dax)

### AMORLINC

Depreciation per period under French accounting, straight-line.

```dax
AMORLINC(<cost>, <date_purchased>, <first_period>, <salvage>, <period>, <rate>[, <basis>])
```

**Example:**

```dax
AMORLINC(2400, DATE(2025, 1, 1), DATE(2025, 12, 31), 300, 1, 0.15)
```

Result: `360`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/amorlinc-function-dax)

### COUPDAYBS

Days from the start of the coupon period to settlement.

```dax
COUPDAYBS(<settlement>, <maturity>, <frequency>[, <basis>])
```

**Example:**

```dax
COUPDAYBS(DATE(2025, 3, 1), DATE(2027, 1, 1), 2)
```

Result: `60`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/coupdaybs-function-dax)

### COUPDAYS

Days in the coupon period containing settlement.

```dax
COUPDAYS(<settlement>, <maturity>, <frequency>[, <basis>])
```

**Example:**

```dax
COUPDAYS(DATE(2025, 3, 1), DATE(2027, 1, 1), 2)
```

Result: `180`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/coupdays-function-dax)

### COUPDAYSNC

Days from settlement to the next coupon.

```dax
COUPDAYSNC(<settlement>, <maturity>, <frequency>[, <basis>])
```

**Example:**

```dax
COUPDAYSNC(DATE(2025, 3, 1), DATE(2027, 1, 1), 2)
```

Result: `120`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/coupdaysnc-function-dax)

### COUPNCD

Next coupon date after settlement.

```dax
COUPNCD(<settlement>, <maturity>, <frequency>[, <basis>])
```

**Example:**

```dax
COUPNCD(DATE(2025, 3, 1), DATE(2027, 1, 1), 2)
```

Result: `2025-07-01`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/coupncd-function-dax)

### COUPNUM

Number of coupons left between settlement and maturity.

```dax
COUPNUM(<settlement>, <maturity>, <frequency>[, <basis>])
```

**Example:**

```dax
COUPNUM(DATE(2025, 3, 1), DATE(2027, 1, 1), 2)
```

Result: `4`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/coupnum-function-dax)

### COUPPCD

Last coupon date before settlement.

```dax
COUPPCD(<settlement>, <maturity>, <frequency>[, <basis>])
```

**Example:**

```dax
COUPPCD(DATE(2025, 3, 1), DATE(2027, 1, 1), 2)
```

Result: `2025-01-01`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/couppcd-function-dax)

### CUMIPMT

Total loan interest paid between two periods.

```dax
CUMIPMT(<rate>, <nper>, <pv>, <start_period>, <end_period>, <type>)
```

**Example:**

```dax
CUMIPMT(0.06 / 12, 36, 10000, 1, 12, 0)
```

Result: `-514.694`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/cumipmt-function-dax)

### CUMPRINC

Total loan principal paid between two periods.

```dax
CUMPRINC(<rate>, <nper>, <pv>, <start_period>, <end_period>, <type>)
```

**Example:**

```dax
CUMPRINC(0.06 / 12, 36, 10000, 1, 12, 0)
```

Result: `-3135.94`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/cumprinc-function-dax)

### DB

Depreciation by the fixed-declining balance method.

```dax
DB(<cost>, <salvage>, <life>, <period>[, <month>])
```

**Example:**

```dax
DB(10000, 1000, 5, 1)
```

Result: `3690`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/db-function-dax)

### DDB

Depreciation by double-declining balance, or another rate you set.

```dax
DDB(<cost>, <salvage>, <life>, <period>[, <factor>])
```

**Example:**

```dax
DDB(10000, 1000, 5, 1)
```

Result: `4000`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/ddb-function-dax)

### DISC

Discount rate of a security.

```dax
DISC(<settlement>, <maturity>, <pr>, <redemption>[, <basis>])
```

**Example:**

```dax
DISC(DATE(2025, 1, 1), DATE(2025, 12, 31), 97, 100)
```

Result: `0.03`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/disc-function-dax)

### DOLLARDE

Changes a fractional dollar price to a decimal one.

```dax
DOLLARDE(<fractional_dollar>, <fraction>)
```

**Example:**

```dax
DOLLARDE(1.02, 16)
```

Result: `1.125`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/dollarde-function-dax)

### DOLLARFR

Changes a decimal dollar price to a fractional one.

```dax
DOLLARFR(<decimal_dollar>, <fraction>)
```

**Example:**

```dax
DOLLARFR(1.125, 16)
```

Result: `1.02`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/dollarfr-function-dax)

### DURATION

Macaulay duration of a security with a par value of $100.

```dax
DURATION(<settlement>, <maturity>, <coupon>, <yld>, <frequency>[, <basis>])
```

**Example:**

```dax
DURATION(DATE(2025, 1, 1), DATE(2030, 1, 1), 0.05, 0.04, 2)
```

Result: `4.4989`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/duration-function-dax)

### EFFECT

Effective yearly interest rate from the nominal rate.

```dax
EFFECT(<nominal_rate>, <npery>)
```

**Example:**

```dax
EFFECT(0.06, 12)
```

Result: `0.0616778`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/effect-function-dax)

### FV

Future value of an investment at a constant rate.

```dax
FV(<rate>, <nper>, <pmt>[, <pv>[, <type>]])
```

**Example:**

```dax
FV(0.06 / 12, 12, -100)
```

Result: `1233.56`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/fv-function-dax)

### INTRATE

Interest rate of a fully invested security.

```dax
INTRATE(<settlement>, <maturity>, <investment>, <redemption>[, <basis>])
```

**Example:**

```dax
INTRATE(DATE(2025, 1, 1), DATE(2025, 7, 1), 1000, 1030)
```

Result: `0.06`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/intrate-function-dax)

### IPMT

Interest part of one loan payment.

```dax
IPMT(<rate>, <per>, <nper>, <pv>[, <fv>[, <type>]])
```

**Example:**

```dax
IPMT(0.06 / 12, 1, 36, 10000)
```

Result: `-50`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/ipmt-function-dax)

### ISPMT

Interest for one period of a loan with equal principal payments.

```dax
ISPMT(<rate>, <per>, <nper>, <pv>)
```

**Example:**

```dax
ISPMT(0.06 / 12, 1, 36, 10000)
```

Result: `-48.6111`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/ispmt-function-dax)

### MDURATION

Modified duration of a security with a par value of $100.

```dax
MDURATION(<settlement>, <maturity>, <coupon>, <yld>, <frequency>[, <basis>])
```

**Example:**

```dax
MDURATION(DATE(2025, 1, 1), DATE(2030, 1, 1), 0.05, 0.04, 2)
```

Result: `4.41069`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/mduration-function-dax)

### NOMINAL

Nominal yearly interest rate from the effective rate.

```dax
NOMINAL(<effect_rate>, <npery>)
```

**Example:**

```dax
NOMINAL(0.0617, 12)
```

Result: `0.060021`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/nominal-function-dax)

### NPER

Number of payments needed at a constant rate.

```dax
NPER(<rate>, <pmt>, <pv>[, <fv>[, <type>]])
```

**Example:**

```dax
NPER(0.06 / 12, -200, 10000)
```

Result: `57.6801`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/nper-function-dax)

### ODDFPRICE

Price per $100 when the first period is unusually short or long.

```dax
ODDFPRICE(<settlement>, <maturity>, <issue>, <first_coupon>, <rate>, <yld>, <redemption>, <frequency>[, <basis>])
```

**Example:**

```dax
ODDFPRICE(DATE(2025, 3, 1), DATE(2030, 1, 1), DATE(2025, 2, 1), DATE(2025, 7, 1), 0.05, 0.04, 100, 2)
```

Result: `104.355`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/oddfprice-function-dax)

### ODDFYIELD

Yield when the first period is unusually short or long.

```dax
ODDFYIELD(<settlement>, <maturity>, <issue>, <first_coupon>, <rate>, <pr>, <redemption>, <frequency>[, <basis>])
```

**Example:**

```dax
ODDFYIELD(DATE(2025, 3, 1), DATE(2030, 1, 1), DATE(2025, 2, 1), DATE(2025, 7, 1), 0.05, 104, 100, 2)
```

Result: `0.0407975`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/oddfyield-function-dax)

### ODDLPRICE

Price per $100 when the last period is unusually short or long.

```dax
ODDLPRICE(<settlement>, <maturity>, <last_interest>, <rate>, <yld>, <redemption>, <frequency>[, <basis>])
```

**Example:**

```dax
ODDLPRICE(DATE(2025, 3, 1), DATE(2025, 5, 1), DATE(2025, 1, 1), 0.05, 0.04, 100, 2)
```

Result: `100.16`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/oddlprice-function-dax)

### ODDLYIELD

Yield when the last period is unusually short or long.

```dax
ODDLYIELD(<settlement>, <maturity>, <last_interest>, <rate>, <pr>, <redemption>, <frequency>[, <basis>])
```

**Example:**

```dax
ODDLYIELD(DATE(2025, 3, 1), DATE(2025, 5, 1), DATE(2025, 1, 1), 0.05, 100, 100, 2)
```

Result: `0.0495868`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/oddlyield-function-dax)

### PDURATION

Periods needed for an investment to reach a target value.

```dax
PDURATION(<rate>, <pv>, <fv>)
```

**Example:**

```dax
PDURATION(0.05, 1000, 2000)
```

Result: `14.2067`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/pduration-function-dax)

### PMT

Payment per period on a loan at a constant rate.

```dax
PMT(<rate>, <nper>, <pv>[, <fv>[, <type>]])
```

**Example:**

```dax
PMT(0.06 / 12, 36, 10000)
```

Result: `-304.219`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/pmt-function-dax)

### PPMT

Principal part of one loan payment.

```dax
PPMT(<rate>, <per>, <nper>, <pv>[, <fv>[, <type>]])
```

**Example:**

```dax
PPMT(0.06 / 12, 1, 36, 10000)
```

Result: `-254.219`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/ppmt-function-dax)

### PRICE

Price per $100 of a security paying interest regularly.

```dax
PRICE(<settlement>, <maturity>, <rate>, <yld>, <redemption>, <frequency>[, <basis>])
```

**Example:**

```dax
PRICE(DATE(2025, 1, 1), DATE(2030, 1, 1), 0.05, 0.04, 100, 2)
```

Result: `104.491`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/price-function-dax)

### PRICEDISC

Price per $100 of a discounted security.

```dax
PRICEDISC(<settlement>, <maturity>, <discount>, <redemption>[, <basis>])
```

**Example:**

```dax
PRICEDISC(DATE(2025, 1, 1), DATE(2025, 7, 1), 0.04, 100)
```

Result: `98`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/pricedisc-function-dax)

### PRICEMAT

Price per $100 of a security paying interest at maturity.

```dax
PRICEMAT(<settlement>, <maturity>, <issue>, <rate>, <yld>[, <basis>])
```

**Example:**

```dax
PRICEMAT(DATE(2025, 3, 1), DATE(2026, 1, 1), DATE(2025, 1, 1), 0.05, 0.04)
```

Result: `100.78`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/pricemat-function-dax)

### PV

Present value of a loan or investment at a constant rate.

```dax
PV(<rate>, <nper>, <pmt>[, <fv>[, <type>]])
```

**Example:**

```dax
PV(0.06 / 12, 36, -300)
```

Result: `9861.3`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/pv-function-dax)

### RATE

Interest rate per period of an annuity.

```dax
RATE(<nper>, <pmt>, <pv>[, <fv>[, <type>[, <guess>]]])
```

**Example:**

```dax
RATE(36, -300, 10000) * 12
```

Result: `0.050648`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/rate-function-dax)

### RECEIVED

Amount received at maturity for a fully invested security.

```dax
RECEIVED(<settlement>, <maturity>, <investment>, <discount>[, <basis>])
```

**Example:**

```dax
RECEIVED(DATE(2025, 1, 1), DATE(2025, 7, 1), 1000, 0.04)
```

Result: `1020.41`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/received-function-dax)

### RRI

Growth rate per period that takes one value to another. Useful for CAGR.

```dax
RRI(<nper>, <pv>, <fv>)
```

**Example:**

```dax
RRI(5, 1000, 1500)
```

Result: `0.0844718`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/rri-function-dax)

### SLN

Straight-line depreciation for one period.

```dax
SLN(<cost>, <salvage>, <life>)
```

**Example:**

```dax
SLN(10000, 1000, 5)
```

Result: `1800`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/sln-function-dax)

### SYD

Sum-of-years'-digits depreciation.

```dax
SYD(<cost>, <salvage>, <life>, <per>)
```

**Example:**

```dax
SYD(10000, 1000, 5, 1)
```

Result: `3000`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/syd-function-dax)

### TBILLEQ

Bond-equivalent yield of a Treasury bill.

```dax
TBILLEQ(<settlement>, <maturity>, <discount>)
```

**Example:**

```dax
TBILLEQ(DATE(2025, 1, 1), DATE(2025, 6, 1), 0.04)
```

Result: `0.0412476`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/tbilleq-function-dax)

### TBILLPRICE

Price per $100 of a Treasury bill.

```dax
TBILLPRICE(<settlement>, <maturity>, <discount>)
```

**Example:**

```dax
TBILLPRICE(DATE(2025, 1, 1), DATE(2025, 6, 1), 0.04)
```

Result: `98.3222`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/tbillprice-function-dax)

### TBILLYIELD

Yield of a Treasury bill.

```dax
TBILLYIELD(<settlement>, <maturity>, <pr>)
```

**Example:**

```dax
TBILLYIELD(DATE(2025, 1, 1), DATE(2025, 6, 1), 98)
```

Result: `0.0486552`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/tbillyield-function-dax)

### VDB

Declining-balance depreciation over any span, part periods included.

```dax
VDB(<cost>, <salvage>, <life>, <start_period>, <end_period>[, <factor>[, <no_switch>]])
```

**Example:**

```dax
VDB(10000, 1000, 5, 0, 1)
```

Result: `4000`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/vdb-function-dax)

### XIRR

Internal rate of return for cash flows on irregular dates.

```dax
XIRR(<table>, <values>, <dates>, [, <guess>[, <alternateResult>]])
```

**Example:**

```dax
XIRR(DATATABLE("Date", DATETIME, "Cash", DOUBLE, {{"2025-01-01", -1000}, {"2026-01-01", 1100}}), [Cash], [Date])
```

Result: `0.1`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/xirr-function-dax)

### XNPV

Present value of cash flows on irregular dates.

```dax
XNPV(<table>, <values>, <dates>, <rate>)
```

**Example:**

```dax
XNPV(DATATABLE("Date", DATETIME, "Cash", DOUBLE, {{"2025-01-01", -1000}, {"2026-01-01", 1100}}), [Cash], [Date], 0.05)
```

Result: `47.619`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/xnpv-function-dax)

### YIELD

Yield of a security paying interest regularly.

```dax
YIELD(<settlement>, <maturity>, <rate>, <pr>, <redemption>, <frequency>[, <basis>])
```

**Example:**

```dax
YIELD(DATE(2025, 1, 1), DATE(2030, 1, 1), 0.05, 104, 100, 2)
```

Result: `0.041069`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/yield-function-dax)

### YIELDDISC

Yearly yield of a discounted security.

```dax
YIELDDISC(<settlement>, <maturity>, <pr>, <redemption>[, <basis>])
```

**Example:**

```dax
YIELDDISC(DATE(2025, 1, 1), DATE(2025, 7, 1), 98, 100)
```

Result: `0.0408163`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/yielddisc-function-dax)

### YIELDMAT

Yearly yield of a security paying interest at maturity.

```dax
YIELDMAT(<settlement>, <maturity>, <issue>, <rate>, <pr>[, <basis>])
```

**Example:**

```dax
YIELDMAT(DATE(2025, 3, 1), DATE(2026, 1, 1), DATE(2025, 1, 1), 0.05, 100)
```

Result: `0.0495868`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/yieldmat-function-dax)
