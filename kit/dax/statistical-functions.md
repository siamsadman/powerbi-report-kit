# DAX: statistical functions

Where no limits are noted, a function works in calculated columns, calculated tables, measures and visual calculations. Each "Page" link opens the Microsoft page, with examples and full details.

### BETA.DIST

Beta distribution.

```dax
BETA.DIST(x,alpha,beta,cumulative,[A],[B])
```

**Example:**

```dax
BETA.DIST(0.5, 2, 3, TRUE())
```

Result: `0.6875`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/beta-dist-function-dax)

### BETA.INV

Inverse of the beta distribution.

```dax
BETA.INV(probability,alpha,beta,[A],[B])
```

**Example:**

```dax
BETA.INV(0.5, 2, 3)
```

Result: `0.385728`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/beta-inv-function-dax)

### CHISQ.DIST

Chi-squared distribution.

```dax
CHISQ.DIST(<x>, <deg_freedom>, <cumulative>)
```

**Example:**

```dax
CHISQ.DIST(3, 2, TRUE())
```

Result: `0.77687`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/chisq-dist-function-dax)

### CHISQ.DIST.RT

Right-tail probability of the chi-squared distribution.

```dax
CHISQ.DIST.RT(<x>, <deg_freedom>)
```

**Example:**

```dax
CHISQ.DIST.RT(3, 2)
```

Result: `0.22313`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/chisq-dist-rt-function-dax)

### CHISQ.INV

Inverse of the left-tail chi-squared probability.

```dax
CHISQ.INV(probability,deg_freedom)
```

**Example:**

```dax
CHISQ.INV(0.95, 2)
```

Result: `5.99146`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/chisq-inv-function-dax)

### CHISQ.INV.RT

Inverse of the right-tail chi-squared probability.

```dax
CHISQ.INV.RT(probability,deg_freedom)
```

**Example:**

```dax
CHISQ.INV.RT(0.05, 2)
```

Result: `5.99146`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/chisq-inv-rt-function-dax)

### COMBIN

Number of ways to choose items when order doesn't matter.

```dax
COMBIN(number, number_chosen)
```

**Example:**

```dax
COMBIN(5, 2)
```

Result: `10`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/combin-function-dax)

### COMBINA

Same as COMBIN, but items can repeat.

```dax
COMBINA(number, number_chosen)
```

**Example:**

```dax
COMBINA(5, 2)
```

Result: `15`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/combina-function-dax)

### CONFIDENCE.NORM

Margin of error for an average, using a normal distribution.

```dax
CONFIDENCE.NORM(alpha,standard_dev,size)
```

**Example:**

```dax
CONFIDENCE.NORM(0.05, 10, 100)
```

Result: `1.95996`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/confidence-norm-function-dax)

### CONFIDENCE.T

Margin of error for an average, using Student's t.

```dax
CONFIDENCE.T(alpha,standard_dev,size)
```

**Example:**

```dax
CONFIDENCE.T(0.05, 10, 100)
```

Result: `1.98422`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/confidence-t-function-dax)

### EXPON.DIST

Exponential distribution, such as time between events.

```dax
EXPON.DIST(x,lambda,cumulative)
```

**Example:**

```dax
EXPON.DIST(1, 2, TRUE())
```

Result: `0.864665`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/expon-dist-function-dax)

### GEOMEAN

Geometric mean of a column.

```dax
GEOMEAN(<column>)
```

**Example:**

```dax
GEOMEAN(Sales[Quantity])
```

Result: `3.38472`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/geomean-function-dax)

### GEOMEANX

Works out an expression for each row and returns the geometric mean.

```dax
GEOMEANX(<table>, <expression>)
```

**Example:**

```dax
GEOMEANX({1, 2, 4}, [Value])
```

Result: `2`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/geomeanx-function-dax)

### LINEST

Fits a straight line to columns of data. Returns a table with slope, intercept and statistics.

```dax
LINEST ( <columnY>, <columnX>[, …][, <const>] )
```

**Example:**

```dax
SELECTCOLUMNS(LINEST(Sales[Cost Amount], Sales[Amount]), "Slope", ROUND([Slope1], 3), "Intercept", ROUND([Intercept], 3))
```

Returns a table, 1 row: `0.725, -7.589`.

- [Page](https://learn.microsoft.com/en-us/dax/linest-function-dax)

### LINESTX

Like LINEST, for expressions worked out on each row.

```dax
LINESTX ( <table>, <expressionY>, <expressionX>[, …][, <const>] )
```

**Example:**

```dax
SELECTCOLUMNS(LINESTX(VALUES('Product'[Product]), [Profit], [Revenue]), "Slope", ROUND([Slope1], 3), "Intercept", ROUND([Intercept], 1))
```

Returns a table, 1 row: `0.14, 17182.8`.

- [Page](https://learn.microsoft.com/en-us/dax/linestx-function-dax)

### MEDIAN

Middle value of a column.

```dax
MEDIAN(<column>)
```

**Example:**

```dax
MEDIAN(Sales[Quantity])
```

Result: `4`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/median-function-dax)

### MEDIANX

Works out an expression for each row and returns the middle result.

```dax
MEDIANX(<table>, <expression>)
```

**Example:**

```dax
MEDIANX(VALUES('Product'[Product]), [Revenue])
```

Result: `86562.375`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/medianx-function-dax)

### NORM.DIST

Normal distribution for a mean and standard deviation.

```dax
NORM.DIST(X, Mean, Standard_dev, Cumulative)
```

**Example:**

```dax
NORM.DIST(110, 100, 10, TRUE())
```

Result: `0.841345`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/norm-dist-function-dax)

### NORM.INV

Inverse of the normal distribution.

```dax
NORM.INV(Probability, Mean, Standard_dev)
```

**Example:**

```dax
NORM.INV(0.9, 100, 10)
```

Result: `112.816`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/norm-inv-function-dax)

### NORM.S.DIST

Standard normal distribution (mean 0, standard deviation 1).

```dax
NORM.S.DIST(Z, Cumulative)
```

**Example:**

```dax
NORM.S.DIST(1, TRUE())
```

Result: `0.841345`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/norm-s-dist-function-dax)

### NORM.S.INV

Inverse of the standard normal distribution.

```dax
NORM.S.INV(Probability)
```

**Example:**

```dax
NORM.S.INV(0.975)
```

Result: `1.95996`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/norm-s-inv-function-dax)

### PERCENTILE.EXC

Percentile of a column, with k above 0 and below 1.

```dax
PERCENTILE.EXC(<column>, <k>)
```

**Example:**

```dax
PERCENTILE.EXC(Sales[Amount], 0.9)
```

Result: `230`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/percentile-exc-function-dax)

### PERCENTILE.INC

Percentile of a column, with k from 0 to 1.

```dax
PERCENTILE.INC(<column>, <k>)
```

**Example:**

```dax
PERCENTILE.INC(Sales[Amount], 0.9)
```

Result: `230`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/percentile-inc-function-dax)

### PERCENTILEX.EXC

Percentile of a per-row expression, with k above 0 and below 1.

```dax
PERCENTILEX.EXC(<table>, <expression>, k)
```

**Example:**

```dax
PERCENTILEX.EXC(VALUES('Product'[Product]), [Revenue], 0.5)
```

Result: `86562.375`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/percentilex-exc-function-dax)

### PERCENTILEX.INC

Percentile of a per-row expression, with k from 0 to 1.

```dax
PERCENTILEX.INC(<table>, <expression>;, k)
```

**Example:**

```dax
PERCENTILEX.INC(VALUES('Product'[Product]), [Revenue], 0.9)
```

Result: `118079.625`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/percentilex-inc-function-dax)

### PERMUT

Number of ways to arrange items when order matters.

```dax
PERMUT(number, number_chosen)
```

**Example:**

```dax
PERMUT(5, 2)
```

Result: `20`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/permut-function-dax)

### POISSON.DIST

Poisson distribution, such as number of events in a period.

```dax
POISSON.DIST(x,mean,cumulative)
```

**Example:**

```dax
POISSON.DIST(2, 3, FALSE())
```

Result: `0.224042`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/poisson-dist-function-dax)

### RANK.EQ

Rank of a number within a column.

```dax
RANK.EQ(<value>, <columnName>[, <order>])
```

**Example:**

```dax
RANK.EQ(3, 'Product'[Product Key], ASC)
```

Result: `3`.

- **Options:** `order`: 0 or DESC, 1 or ASC.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/rank-eq-function-dax)

### RANKX

Ranks a value against an expression worked out for each row of a table. Highest is 1 unless you set the order.

```dax
RANKX(<table>, <expression>[, <value>[, <order>[, <ties>]]])
```

**Example:**

```dax
ADDCOLUMNS(VALUES('Product'[Product]), "Rank", RANKX(ALL('Product'[Product]), [Revenue]))
```

Returns a table, 6 rows: `Tea, 6`; `Coffee, 5`; `Juice, 4`; `Bread, 3`; `Cheese, 2`; `Cake, 1`.

- **Options:** `order`: 0 or DESC = highest is 1 (default); 1 or ASC = lowest is 1. `ties`: Skip (default) or Dense, which leaves no gaps.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/rankx-function-dax)

### SAMPLE

Returns a set number of sample rows from a table.

```dax
SAMPLE(<n_value>, <table>, <orderBy_expression>, [<order>[, <orderBy_expression>, [<order>]]…])
```

**Example:**

```dax
SAMPLE(2, VALUES('Product'[Product]), 'Product'[Product], ASC)
```

Returns a table, 2 rows: `Bread`; `Tea`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/sample-function-dax)

### SAMPLECARTESIANPOINTSBYCOVER

Thins out overlapping points for a scatter chart. Mostly written by Power BI.

```dax
SAMPLECARTESIANPOINTSBYCOVER(<Size>, <Table>, <XAxis>, <YAxis>[, <Radius>] [, <MaxMinRatio>] [, <MaxBlankRatio>] )
```

**Example:**

```dax
COUNTROWS(SAMPLECARTESIANPOINTSBYCOVER(30, SUMMARIZECOLUMNS('Calendar'[Date], "Units", [Units Sold], "Money", [Revenue]), [Units], [Money]))
```

Result: `30`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/samplecartesianpointsbycover-function-dax)

### STDEV.S

Standard deviation, treating the data as a sample.

```dax
STDEV.S(<ColumnName>)
```

**Example:**

```dax
STDEV.S(Sales[Quantity])
```

Result: `2.00113`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/stdev-s-function-dax)

### STDEV.P

Standard deviation, treating the data as the whole population.

```dax
STDEV.P(<ColumnName>)
```

**Example:**

```dax
STDEV.P(Sales[Quantity])
```

Result: `2.0009`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/stdev-p-function-dax)

### STDEVX.S

Sample standard deviation of a per-row expression.

```dax
STDEVX.S(<table>, <expression>)
```

**Example:**

```dax
STDEVX.S(VALUES('Product'[Product]), [Revenue])
```

Result: `29540.554`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/stdevx-s-function-dax)

### STDEVX.P

Population standard deviation of a per-row expression.

```dax
STDEVX.P(<table>, <expression>)
```

**Example:**

```dax
STDEVX.P(VALUES('Product'[Product]), [Revenue])
```

Result: `26966.7129`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/stdevx-p-function-dax)

### T.DIST

Left-tail Student's t distribution.

```dax
T.DIST(X,Deg_freedom,Cumulative)
```

**Example:**

```dax
T.DIST(2, 10, TRUE())
```

Result: `0.963306`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/t-dist-function-dax)

### T.DIST.2T

Two-tail Student's t distribution.

```dax
T.DIST.2T(X,Deg_freedom)
```

**Example:**

```dax
T.DIST.2T(2, 10)
```

Result: `0.073388`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/t-dist-2t-function-dax)

### T.DIST.RT

Right-tail Student's t distribution.

```dax
T.DIST.RT(X,Deg_freedom)
```

**Example:**

```dax
T.DIST.RT(2, 10)
```

Result: `0.036694`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/t-dist-rt-function-dax)

### T.INV

Inverse of the left-tail t distribution.

```dax
T.INV(Probability,Deg_freedom)
```

**Example:**

```dax
T.INV(0.975, 10)
```

Result: `2.22814`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/t-inv-function-dax)

### T.INV.2T

Inverse of the two-tail t distribution.

```dax
T.INV.2T(Probability,Deg_freedom)
```

**Example:**

```dax
T.INV.2T(0.05, 10)
```

Result: `2.22814`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/t-inv-2t-function-dax)

### VAR.S

Variance, treating the data as a sample.

```dax
VAR.S(<columnName>)
```

**Example:**

```dax
VAR.S(Sales[Quantity])
```

Result: `4.00453`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/var-s-function-dax)

### VAR.P

Variance, treating the data as the whole population.

```dax
VAR.P(<columnName>)
```

**Example:**

```dax
VAR.P(Sales[Quantity])
```

Result: `4.00362`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/var-p-function-dax)

### VARX.S

Sample variance of a per-row expression.

```dax
VARX.S(<table>, <expression>)
```

**Example:**

```dax
VARX.S(VALUES('Product'[Product]), [Units Sold])
```

Result: `75.6`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/varx-s-function-dax)

### VARX.P

Population variance of a per-row expression.

```dax
VARX.P(<table>, <expression>)
```

**Example:**

```dax
VARX.P(VALUES('Product'[Product]), [Units Sold])
```

Result: `63`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/varx-p-function-dax)
