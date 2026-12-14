# Star schema: which tables to make and how to connect them

How to shape data before building a report. The worked example was loaded in Power BI Desktop 2.160 on 2026-12-13, and every number marked **Tested** was checked by hand.

| I want to | Go to |
| --- | --- |
| Know the basic idea | [The idea](#the-idea) |
| Turn my data into tables | [Steps](#steps) |
| See it written in TMDL | [Worked example](#worked-example-tested) |
| Set up a relationship | [Relationships](#relationships) |
| Use two dates, such as ordered and shipped | [Two dates](#two-dates-role-playing-tested) |
| Connect things that go many to many | [Many to many](#many-to-many) |
| Keep history when a customer moves | [Things that change](#things-that-change-over-time-tested) |
| Find out why a number is wrong | [When numbers look wrong](#when-numbers-look-wrong) |

## The idea

Two kinds of table:

| | Fact table | Dimension table |
| --- | --- | --- |
| Holds | Things that happened: orders, visits, stock counts | Things they're about: products, customers, dates |
| Columns | Keys and numbers | One unique key and descriptions |
| Rows | Many, and growing | Few |
| In a report | You **add it up** | You **filter and group** by it |

The fact table sits in the middle with dimension tables around it, like a star:

```
              Date
               |
 Customer -- Orders -- Product
               |
          Order Flags
```

Filters flow from the dimensions into the fact table. Picking "Tea" in Product leaves only the tea rows in Orders.

**Why bother?** Formulas stay short, reports are faster, and one slicer can filter several fact tables. One big flat table seems easier, but it repeats text, gets slow, and breaks down as soon as a second fact, such as targets, is added.

## Steps

1. **Choose what happened.** One fact table for each kind of event: orders, visits, targets.
2. **Decide the grain:** what one row stands for, such as "one order line". Write it as the table's description. Never mix grains in one table.
3. **List the dimensions:** who, what, where, when, how.
4. **List the numbers:** quantity, amount, cost. They must fit the grain. An order's shipping cost doesn't belong on every order line, because it would be counted several times.
5. **Give each dimension one unique key** and put that key in the fact table.
6. **Share dimensions** between fact tables. One Product table filters both orders and targets.
7. **Write measures** for every number, and hide the keys and number columns in the fact table.

## Keys

- A relationship uses **one column** on each side. If a row is only unique by two columns, join them into one column in both tables.
- If the source has no unique column, add a number in Power Query with `Table.AddIndexColumn`, then merge it into the fact table. This is called a **surrogate key**.
- Use the same type on both sides, whole numbers if possible. A text key on one side and a number on the other still worked in the test, but don't rely on it.
- The key on the one side can't repeat. If it does, the refresh fails: "contains a duplicate value '1' and this is not allowed for columns on the one side" (Tested).
- Hide all keys.

## Worked example (Tested)

A small shop. Grain: one row per order line.

`tables/Orders.tmdl`, the fact table:

```tmdl
/// One row per order line. Made-up data.
table Orders

	measure Revenue = SUM(Orders[Amount])
		formatString: $#,##0

	/// Same orders, but counted on the day they shipped
	measure 'Revenue by Ship Date' = CALCULATE([Revenue], USERELATIONSHIP(Orders[Ship Date], 'Date'[Date]))
		formatString: $#,##0

	column 'Order Number'
		dataType: string
		summarizeBy: none
		sourceColumn: Order Number

	column 'Order Date'
		dataType: dateTime
		isHidden
		formatString: yyyy-mm-dd
		summarizeBy: none
		sourceColumn: Order Date

	column 'Ship Date'
		dataType: dateTime
		isHidden
		formatString: yyyy-mm-dd
		summarizeBy: none
		sourceColumn: Ship Date

	column 'Product Key'
		dataType: int64
		isHidden
		summarizeBy: none
		sourceColumn: Product Key

	column 'Customer Key'
		dataType: int64
		isHidden
		summarizeBy: none
		sourceColumn: Customer Key

	column 'Flags Key'
		dataType: int64
		isHidden
		summarizeBy: none
		sourceColumn: Flags Key

	column Amount
		dataType: decimal
		isHidden
		summarizeBy: none
		sourceColumn: Amount

	partition Orders = m
		mode: import
		source =
				let
					Source = #table(
						type table [#"Order Number" = text, #"Order Date" = date, #"Ship Date" = date, #"Product Key" = Int64.Type, #"Customer Key" = Int64.Type, #"Flags Key" = Int64.Type, Amount = Currency.Type],
						{
							{"1001", #date(2025, 1, 10), #date(2025, 1, 12), 1, 1, 1, 100},
							{"1001", #date(2025, 1, 10), #date(2025, 2, 2), 2, 1, 1, 80},
							{"1002", #date(2025, 2, 5), #date(2025, 2, 6), 3, 2, 2, 60},
							{"1003", #date(2025, 3, 15), #date(2025, 3, 20), 1, 3, 1, 80},
							{"1004", #date(2025, 3, 20), #date(2025, 4, 1), 4, 2, 3, 40}
						}
					)
				in
					Source
```

`tables/Product.tmdl`, a dimension:

```tmdl
/// One row per product
table Product

	column 'Product Key'
		dataType: int64
		isHidden
		isKey
		summarizeBy: none
		sourceColumn: Product Key

	column Product
		dataType: string
		summarizeBy: none
		sourceColumn: Product

	column Category
		dataType: string
		summarizeBy: none
		sourceColumn: Category

	hierarchy Products

		level Category
			column: Category

		level Product
			column: Product

	partition Product = m
		mode: import
		source =
				let
					Source = #table(
						type table [#"Product Key" = Int64.Type, Product = text, Category = text],
						{{1, "Tea", "Drinks"}, {2, "Coffee", "Drinks"}, {3, "Juice", "Drinks"}, {4, "Bread", "Food"}}
					)
				in
					Source
```

`relationships.tmdl`:

```tmdl
relationship 'Orders to Product'
	fromColumn: Orders.'Product Key'
	toColumn: Product.'Product Key'

relationship 'Orders to Customer'
	fromColumn: Orders.'Customer Key'
	toColumn: Customer.'Customer Key'

relationship 'Orders to Flags'
	fromColumn: Orders.'Flags Key'
	toColumn: 'Order Flags'.'Flags Key'

relationship 'Orders to Date'
	fromColumn: Orders.'Order Date'
	toColumn: Date.Date
```

Result: Drinks 320, Food 40, total 360. The other tables are written the same way and are described below.

## Relationships

`fromColumn` is the many side (fact) and `toColumn` is the one side (dimension). Leave the rest out for a normal one-to-many relationship. All settings are in [tmdl-properties.md](tmdl-properties.md#relationship).

| Type | In TMDL | Use it |
| --- | --- | --- |
| One to many | Nothing extra | **Nearly always** |
| Many to many | `toCardinality: many` | Targets at a higher level. See [below](#targets-at-a-higher-level-tested) |
| One to one | `fromCardinality: one` and `crossFilteringBehavior: bothDirections` | Rarely. Merge the two tables instead. Without `bothDirections` it's refused (Tested) |

**Filter direction:**

| Setting | What happens |
| --- | --- |
| `oneDirection` (normal) | The dimension filters the fact |
| `bothDirections` | The fact also filters the dimension. Slower, and can give filters two possible routes. Use it only for a [bridge table](#bridge-table-tested) |

To let a slicer show only items that have data, don't use `bothDirections`. Put a visual filter on the slicer instead: a measure such as Revenue **is not blank**.

**One active path.** Two tables can have several relationships, but only one can be active. A second active one is refused with "There are ambiguous paths" (Tested).

**A relationship can't have a `///` description** (Tested). Give it a readable name instead.

### Regular and limited relationships

Power BI decides this by itself.

| | Regular | Limited |
| --- | --- | --- |
| When | One to many, inside one source | Many to many, or between two sources |
| Fact rows without a match | Shown under a **blank** item | **Left out** of the list |
| `RELATED` | Works | Doesn't work |

Tested: with Juice missing from Product, its 60 showed up under a blank product. With the Food category missing, the 50 target for Food wasn't listed at all, but was still in the grand total. So a list that doesn't add up to its total can mean a missing match.

## Star or snowflake

A **snowflake** splits a dimension: Product links to Subcategory, which links to Category. Databases often look like that.

**Join them into one Product table** in Power Query. Reports are faster, the field list is shorter, and a hierarchy only works inside one table. Keep the split only if the dimension is very large.

## Two dates (role-playing) (Tested)

An order has an order date and a ship date, but there's one Date table. Two ways:

**1. A second, inactive relationship.** Good when only a few measures need it.

```tmdl
relationship 'Orders shipped to Date'
	isActive: false
	fromColumn: Orders.'Ship Date'
	toColumn: Date.Date
```

Switch it on inside a measure with `USERELATIONSHIP`, as in `Revenue by Ship Date` above.

**2. A copy of the date table.** Better when people want to filter or compare both dates.

```tmdl
/// A copy of Date that filters orders by ship date
table 'Ship Date'
	dataCategory: Time

	column 'Ship Date'
		dataType: dateTime
		isKey
		formatString: yyyy-mm-dd
		summarizeBy: none
		sourceColumn: [Ship Date]

	column 'Ship Month'
		dataType: dateTime
		formatString: mmm yyyy
		summarizeBy: none
		sourceColumn: [Ship Month]

	partition 'Ship Date' = calculated
		mode: import
		source = SELECTCOLUMNS('Date', "Ship Date", 'Date'[Date], "Ship Month", 'Date'[Month Start])
```

Then add a normal relationship from `Orders.'Ship Date'` to `'Ship Date'.'Ship Date'`. Give the columns different names, such as **Ship Month**, so readers can tell them apart.

Both ways gave the same result:

| Month | By order date | By ship date |
| --- | --- | --- |
| January | 180 | 100 |
| February | 60 | 140 |
| March | 120 | 80 |
| April | | 40 |

## Many to many

### Bridge table (Tested)

A product can have two salespeople, and a salesperson several products. Add a table with one row per pair:

| Product Key | Salesperson Key |
| --- | --- |
| 1 | 1 |
| 1 | 2 |
| 2 | 1 |

```tmdl
relationship 'Bridge to Salesperson'
	fromColumn: 'Product Salesperson'.'Salesperson Key'
	toColumn: Salesperson.'Salesperson Key'

relationship 'Bridge to Product'
	crossFilteringBehavior: bothDirections
	fromColumn: 'Product Salesperson'.'Product Key'
	toColumn: Product.'Product Key'
```

- Only the link between the bridge and the table next to the fact is `bothDirections`. **Without it, every salesperson shows the full total of 360**, with no error.
- With it, Kim shows 260 and Lee 280. Together that's more than 360, because tea counts for both. That's right, but explain it to readers.
- Hide the bridge table.

### Targets at a higher level (Tested)

Orders are per product per day. Targets are per category per month. So Target can't link to a unique product.

- **Dates:** store the first day of the month and link to Date as usual.
- **Category:** link many to many, with filters going one way:

```tmdl
relationship 'Target to Category'
	crossFilteringBehavior: oneDirection
	toCardinality: many
	fromColumn: Target.Category
	toColumn: Product.Category
```

- **Guard the measure.** Without this, every drink showed the target of the whole category, 340:

```tmdl
	measure Target = ```
			IF(
				NOT ISFILTERED('Date'[Date]) && NOT ISFILTERED('Product'[Product]),
				SUM('Target'[Target Amount])
			)
			```
		formatString: $#,##0
```

List every column that's more detailed than the target. In the test, grouping by another product column that wasn't in the list showed 340 again. Don't link two fact tables to each other directly; connect both to shared dimensions.

## Things that change over time (Tested)

Ana moves from North to South in March. What should last year's report say?

| Choice | How | Result |
| --- | --- | --- |
| **Type 1:** only the latest | Overwrite the row. A normal refresh does this | All of Ana's orders move to South |
| **Type 2:** keep history | A new row per version | Old orders stay in North |

Type 2 looks like this:

| Customer Key | Customer ID | Customer | Customer Version | Region | Valid From | Valid To | Is Current |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | C-01 | Ana | Ana (until Feb 2025) | North | 2024-01-01 | 2025-02-28 | false |
| 2 | C-02 | Ben | Ben (current) | North | 2024-01-01 | | true |
| 3 | C-01 | Ana | Ana (current) | South | 2025-03-01 | | true |

- The fact table stores **Customer Key**, the version that was valid on the order date. Customer ID isn't unique any more.
- Group by **Customer** for the person (Ana 260), or by **Customer Version** or **Region** for history (North 280, South 80).
- To count people, count Customer ID, not rows.
- Power Query can't build this history, because each refresh starts again from the source. It has to be kept in a database or warehouse.
- Values that change often, such as a price, belong in the fact table.

## Other patterns

| Pattern | What it is | What to do |
| --- | --- | --- |
| **Junk dimension** (Tested) | Several small yes/no or status columns | One table with every combination and a key, such as Order Flags with Channel and Gift Wrapped. Not four tiny tables |
| **Degenerate dimension** (Tested) | An order number: no details of its own | Leave it in the fact table, visible |
| **Factless fact** (Tested) | Events without a number, such as visits | A table with only keys. Count rows: `COUNTROWS(Visits)` |
| **Snapshot** | Stock or balance per day | Don't add it up over time. Use the last day, for example with `LASTDATE`. Not tested here |
| **Disconnected table** | Values to choose from, such as exchange rates | No relationship. A measure reads the choice with `SELECTEDVALUE` |
| **Parent and child** | Employee reports to employee | A table can't link to itself. Split into level columns with `PATH` and `PATHITEM` |

## When numbers look wrong

| What you see | Likely cause |
| --- | --- |
| The same total on every row | No relationship, an inactive one, or filters flowing the other way |
| Every row ranks 1, or a total that doesn't follow a filter | The formula. See [wrong numbers without an error](../dax/writing-dax.md#wrong-numbers-without-an-error) |
| A blank item in a list | Keys in the fact table that are missing from the dimension |
| A list that doesn't add up to its total | A limited relationship leaves rows out, or a bridge table counts some twice |
| A total that's too high | A number stored at the wrong grain and repeated |
| Refresh fails on a duplicate value | The dimension's key isn't unique. Look for extra spaces, and for upper and lower case, which count as the same |
| Dates don't match | A hidden time. Set the type to `date` in Power Query |

## Checklist

- [ ] Every table is either a fact or a dimension, and its description says what one row is
- [ ] Relationships go from fact to dimension, one to many, filtering one way
- [ ] One date table, linked to every fact table
- [ ] No blank items in the dimensions
- [ ] Keys and raw numbers hidden, a measure for every number
- [ ] Totals compared with the source

Next: [writing the measures](modeling-and-dax.md), [loading the data](data-and-refresh.md), [all model properties](tmdl-properties.md).

## Sources (read 2026-12-13)

- [Star schema](https://learn.microsoft.com/en-us/power-bi/guidance/star-schema)
- [Relationships](https://learn.microsoft.com/en-us/power-bi/transform-model/desktop-relationships-understand)
- Guidance on [many to many](https://learn.microsoft.com/en-us/power-bi/guidance/relationships-many-to-many), [one to one](https://learn.microsoft.com/en-us/power-bi/guidance/relationships-one-to-one), [active and inactive](https://learn.microsoft.com/en-us/power-bi/guidance/relationships-active-inactive) and [both directions](https://learn.microsoft.com/en-us/power-bi/guidance/relationships-bidirectional-filtering)
- The example was made up and tested here
