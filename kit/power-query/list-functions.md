# Power Query: list functions

`optional` means you can leave the argument out. `nullable` means it can be null.

### List.Accumulate

Goes through a list carrying a running result. Like a loop.

```powerquery
List.Accumulate(
    list as list,
    seed as any,
    accumulator as function
) as any
```

**Example:**

```powerquery
List.Accumulate({1, 2, 3}, 10, (total, item) => total + item)
```

Result: `16`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-accumulate)

### List.AllTrue

True if every item is true.

```powerquery
List.AllTrue(list as list) as logical
```

**Example:**

```powerquery
List.AllTrue({true, 2 > 1})
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-alltrue)

### List.Alternate

Keeps and skips items in a repeating pattern.

```powerquery
List.Alternate(
    list as list,
    count as number,
    optional repeatInterval as nullable number,
    optional offset as nullable number
) as list
```

**Example:**

```powerquery
List.Alternate({1, 2, 3, 4, 5}, 1, 1)
```

Result: `{2, 4}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-alternate)

### List.AnyTrue

True if any item is true.

```powerquery
List.AnyTrue(list as list) as logical
```

**Example:**

```powerquery
List.AnyTrue({false, 2 > 1})
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-anytrue)

### List.Average

Average of a list.

```powerquery
List.Average(list as list, optional precision as nullable number) as any
```

**Example:**

```powerquery
List.Average({2, 4, 9})
```

Result: `5`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-average)

### List.Buffer

Loads a list into memory so it's worked out once. Can speed up repeated lookups.

```powerquery
List.Buffer(list as list) as list
```

**Example:**

```powerquery
List.Buffer({1, 2, 3})
```

Result: `{1, 2, 3}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-buffer)

### List.Combine

Joins several lists into one.

```powerquery
List.Combine(lists as list) as list
```

**Example:**

```powerquery
List.Combine({{1, 2}, {3}})
```

Result: `{1, 2, 3}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-combine)

### List.ConformToPageReader

For Microsoft's internal use only. [Page](https://learn.microsoft.com/en-us/powerquery-m/list-conformtopagereader)

### List.Contains

True if a list contains a value.

```powerquery
List.Contains(
    list as list,
    value as any,
    optional equationCriteria as any
) as logical
```

**Example:**

```powerquery
List.Contains({"Tea", "Cake"}, "Tea")
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-contains)

### List.ContainsAll

True if a list contains every given value.

```powerquery
List.ContainsAll(
    list as list,
    values as list,
    optional equationCriteria as any
) as logical
```

**Example:**

```powerquery
List.ContainsAll({1, 2, 3}, {1, 3})
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-containsall)

### List.ContainsAny

True if a list contains any given value.

```powerquery
List.ContainsAny(
    list as list,
    values as list,
    optional equationCriteria as any
) as logical
```

**Example:**

```powerquery
List.ContainsAny({1, 2, 3}, {3, 9})
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-containsany)

### List.Count

Number of items.

```powerquery
List.Count(list as list) as number
```

**Example:**

```powerquery
List.Count({1, null, 3})
```

Result: `3`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-count)

### List.Covariance

Covariance of two lists of numbers.

```powerquery
List.Covariance(numberList1 as list, numberList2 as list) as nullable number
```

**Example:**

```powerquery
List.Covariance({1, 2, 3}, {2, 4, 6})
```

Result: `1.33333`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-covariance)

### List.Dates

List of dates from a start, count and step. Used to build date tables.

```powerquery
List.Dates(
    start as date,
    count as number,
    step as duration
) as list
```

**Example:**

```powerquery
List.Dates(#date(2025, 1, 1), 3, #duration(7, 0, 0, 0))
```

Result: `{2025-01-01, 2025-01-08, 2025-01-15}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-dates)

### List.DateTimes

List of dates and times from a start, count and step.

```powerquery
List.DateTimes(
    start as datetime,
    count as number,
    step as duration
) as list
```

**Example:**

```powerquery
List.DateTimes(#datetime(2025, 1, 1, 9, 0, 0), 2, #duration(0, 1, 0, 0))
```

Result: `{2025-01-01 09:00:00, 2025-01-01 10:00:00}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-datetimes)

### List.DateTimeZones

List of dates and times with time zone from a start, count and step.

```powerquery
List.DateTimeZones(
    start as datetimezone,
    count as number,
    step as duration
) as list
```

**Example:**

```powerquery
List.DateTimeZones(#datetimezone(2025, 1, 1, 9, 0, 0, 2, 0), 2, #duration(0, 1, 0, 0))
```

Result: `{2025-01-01 09:00:00 +02:00, 2025-01-01 10:00:00 +02:00}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-datetimezones)

### List.Difference

Items in the first list that aren't in the second.

```powerquery
List.Difference(
    list1 as list,
    list2 as list,
    optional equationCriteria as any
) as list
```

**Example:**

```powerquery
List.Difference({1, 2, 3}, {2})
```

Result: `{1, 3}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-difference)

### List.Distinct

Removes duplicates.

```powerquery
List.Distinct(list as list, optional equationCriteria as any) as list
```

**Example:**

```powerquery
List.Distinct({"Tea", "Cake", "Tea"})
```

Result: `{"Tea", "Cake"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-distinct)

### List.Durations

List of durations from a start, count and step.

```powerquery
List.Durations(
    start as duration,
    count as number,
    step as duration
) as list
```

**Example:**

```powerquery
List.Durations(#duration(0, 1, 0, 0), 2, #duration(0, 1, 0, 0))
```

Result: `{01:00:00, 02:00:00}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-durations)

### List.FindText

Items containing given text.

```powerquery
List.FindText(list as list, text as text) as list
```

**Example:**

```powerquery
List.FindText({"Green tea", "Cake"}, "tea")
```

Result: `{"Green tea"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-findtext)

### List.First

First item, or a default if empty.

```powerquery
List.First(list as list, optional defaultValue as any) as any
```

**Example:**

```powerquery
List.First({}, "None")
```

Result: `"None"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-first)

### List.FirstN

First items, by count or while a condition holds.

```powerquery
List.FirstN(list as list, countOrCondition as any) as any
```

**Example:**

```powerquery
List.FirstN({5, 6, 1, 7}, each _ > 4)
```

Result: `{5, 6}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-firstn)

### List.Generate

Builds a list by repeating a step until a condition fails. Used for paging through APIs.

```powerquery
List.Generate(
    initial as function,
    condition as function,
    next as function,
    optional selector as nullable function
) as list
```

**Example:**

```powerquery
List.Generate(() => 1, each _ < 20, each _ * 2)
```

Result: `{1, 2, 4, 8, 16}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-generate)

### List.InsertRange

Inserts items at a position.

```powerquery
List.InsertRange(
    list as list,
    index as number,
    values as list
) as list
```

**Example:**

```powerquery
List.InsertRange({1, 4}, 1, {2, 3})
```

Result: `{1, 2, 3, 4}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-insertrange)

### List.Intersect

Items found in every list.

```powerquery
List.Intersect(lists as list, optional equationCriteria as any) as list
```

**Example:**

```powerquery
List.Intersect({{1, 2, 3}, {2, 3, 4}})
```

Result: `{2, 3}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-intersect)

### List.IsDistinct

True if there are no duplicates.

```powerquery
List.IsDistinct(list as list, optional equationCriteria as any) as logical
```

**Example:**

```powerquery
List.IsDistinct({1, 2, 2})
```

Result: `false`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-isdistinct)

### List.IsEmpty

True if the list has no items.

```powerquery
List.IsEmpty(list as list) as logical
```

**Example:**

```powerquery
List.IsEmpty({})
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-isempty)

### List.Last

Last item, or a default if empty.

```powerquery
List.Last(list as list, optional defaultValue as any) as any
```

**Example:**

```powerquery
List.Last({1, 2, 3})
```

Result: `3`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-last)

### List.LastN

Last items, by count or while a condition holds.

```powerquery
List.LastN(list as list, optional countOrCondition as any) as any
```

**Example:**

```powerquery
List.LastN({1, 2, 3}, 2)
```

Result: `{2, 3}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-lastn)

### List.MatchesAll

True if every item meets a condition.

```powerquery
List.MatchesAll(list as list, condition as function) as logical
```

**Example:**

```powerquery
List.MatchesAll({5, 6}, each _ > 4)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-matchesall)

### List.MatchesAny

True if any item meets a condition.

```powerquery
List.MatchesAny(list as list, condition as function) as logical
```

**Example:**

```powerquery
List.MatchesAny({1, 6}, each _ > 4)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-matchesany)

### List.Max

Largest item.

```powerquery
List.Max(
    list as list,
    optional default as any,
    optional comparisonCriteria as any,
    optional includeNulls as nullable logical
) as any
```

**Example:**

```powerquery
List.Max({3, 9, 2})
```

Result: `9`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-max)

### List.MaxN

Largest few items.

```powerquery
List.MaxN(
    list as list,
    countOrCondition as any,
    optional comparisonCriteria as any,
    optional includeNulls as nullable logical
) as list
```

**Example:**

```powerquery
List.MaxN({3, 9, 2}, 2)
```

Result: `{9, 3}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-maxn)

### List.Median

Middle item.

```powerquery
List.Median(list as list, optional comparisonCriteria as any) as any
```

**Example:**

```powerquery
List.Median({3, 9, 2})
```

Result: `3`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-median)

### List.Min

Smallest item.

```powerquery
List.Min(
    list as list,
    optional default as any,
    optional comparisonCriteria as any,
    optional includeNulls as nullable logical
) as any
```

**Example:**

```powerquery
List.Min({3, 9, 2})
```

Result: `2`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-min)

### List.MinN

Smallest few items.

```powerquery
List.MinN(
    list as list,
    countOrCondition as any,
    optional comparisonCriteria as any,
    optional includeNulls as nullable logical
) as list
```

**Example:**

```powerquery
List.MinN({3, 9, 2}, 2)
```

Result: `{2, 3}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-minn)

### List.Mode

Most common item.

```powerquery
List.Mode(list as list, optional equationCriteria as any) as any
```

**Example:**

```powerquery
List.Mode({"Tea", "Cake", "Tea"})
```

Result: `"Tea"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-mode)

### List.Modes

Most common items, when several tie.

```powerquery
List.Modes(list as list, optional equationCriteria as any) as list
```

**Example:**

```powerquery
List.Modes({1, 1, 2, 2, 3})
```

Result: `{1, 2}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-modes)

### List.NonNullCount

Number of items that aren't null.

```powerquery
List.NonNullCount(list as list) as number
```

**Example:**

```powerquery
List.NonNullCount({1, null, 3})
```

Result: `2`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-nonnullcount)

### List.Numbers

List of numbers from a start, count and step.

```powerquery
List.Numbers(
    start as number,
    count as number,
    optional increment as nullable number
) as list
```

**Example:**

```powerquery
List.Numbers(10, 4, 5)
```

Result: `{10, 15, 20, 25}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-numbers)

### List.Percentile

One or more percentiles.

```powerquery
List.Percentile(
    list as list,
    percentiles as any,
    optional options as nullable record
) as any
```

**Example:**

```powerquery
List.Percentile({1, 2, 3, 4, 5}, 0.5)
```

Result: `3`.

- **Values:** [PercentileMode.Type](enumerations.md#percentilemodetype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-percentile)

### List.PositionOf

Position of an item, or -1 if missing. Counts from 0.

```powerquery
List.PositionOf(
    list as list,
    value as any,
    optional occurrence as nullable number,
    optional equationCriteria as any
) as any
```

**Example:**

```powerquery
List.PositionOf({"Tea", "Cake"}, "Cake")
```

Result: `1`.

- **Values:** [Occurrence.Type](enumerations.md#occurrencetype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-positionof)

### List.PositionOfAny

Position of any of several items, or -1 if none.

```powerquery
List.PositionOfAny(
    list as list,
    values as list,
    optional occurrence as nullable number,
    optional equationCriteria as any
) as any
```

**Example:**

```powerquery
List.PositionOfAny({"Tea", "Cake", "Milk"}, {"Milk", "Cake"})
```

Result: `1`.

- **Values:** [Occurrence.Type](enumerations.md#occurrencetype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-positionofany)

### List.Positions

List of positions: 0, 1, 2 and so on.

```powerquery
List.Positions(list as list) as list
```

**Example:**

```powerquery
List.Positions({"Tea", "Cake"})
```

Result: `{0, 1}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-positions)

### List.Product

Multiplies the items together.

```powerquery
List.Product(numbersList as list, optional precision as nullable number) as nullable number
```

**Example:**

```powerquery
List.Product({2, 3, 4})
```

Result: `24`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-product)

### List.Random

List of random numbers.

```powerquery
List.Random(count as number, optional seed as nullable number) as list
```

**Example:**

```powerquery
List.Random(2)
```

Changes each time, for example `{0.0523040849027709, 0.248268511261916}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-random)

### List.Range

Part of a list, from a position.

```powerquery
List.Range(
    list as list,
    offset as number,
    optional count as nullable number
) as list
```

**Example:**

```powerquery
List.Range({1, 2, 3, 4}, 1, 2)
```

Result: `{2, 3}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-range)

### List.RemoveFirstN

Drops the first items.

```powerquery
List.RemoveFirstN(list as list, optional countOrCondition as any) as list
```

**Example:**

```powerquery
List.RemoveFirstN({1, 2, 3}, 1)
```

Result: `{2, 3}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-removefirstn)

### List.RemoveItems

Drops every item that appears in a second list.

```powerquery
List.RemoveItems(list1 as list, list2 as list) as list
```

**Example:**

```powerquery
List.RemoveItems({1, 2, 2, 3}, {2})
```

Result: `{1, 3}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-removeitems)

### List.RemoveLastN

Drops the last items.

```powerquery
List.RemoveLastN(list as list, optional countOrCondition as any) as list
```

**Example:**

```powerquery
List.RemoveLastN({1, 2, 3}, 1)
```

Result: `{1, 2}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-removelastn)

### List.RemoveMatchingItems

Drops every item matching a second list. You can set how items are compared.

```powerquery
List.RemoveMatchingItems(
    list1 as list,
    list2 as list,
    optional equationCriteria as any
) as list
```

**Example:**

```powerquery
List.RemoveMatchingItems({"Tea", "TEA", "Cake"}, {"tea"}, Comparer.OrdinalIgnoreCase)
```

Result: `{"Cake"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-removematchingitems)

### List.RemoveNulls

Drops null items.

```powerquery
List.RemoveNulls(list as list) as list
```

**Example:**

```powerquery
List.RemoveNulls({1, null, 3})
```

Result: `{1, 3}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-removenulls)

### List.RemoveRange

Drops items from a position.

```powerquery
List.RemoveRange(
    list as list,
    index as number,
    optional count as nullable number
) as list
```

**Example:**

```powerquery
List.RemoveRange({1, 2, 3, 4}, 1, 2)
```

Result: `{1, 4}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-removerange)

### List.Repeat

Repeats a list a number of times.

```powerquery
List.Repeat(list as list, count as number) as list
```

**Example:**

```powerquery
List.Repeat({"a", "b"}, 2)
```

Result: `{"a", "b", "a", "b"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-repeat)

### List.ReplaceMatchingItems

Replaces items using pairs of old and new values.

```powerquery
List.ReplaceMatchingItems(
    list as list,
    replacements as list,
    optional equationCriteria as any
) as list
```

**Example:**

```powerquery
List.ReplaceMatchingItems({1, 2, 3}, {{2, 20}, {3, 30}})
```

Result: `{1, 20, 30}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-replacematchingitems)

### List.ReplaceRange

Replaces items from a position.

```powerquery
List.ReplaceRange(
    list as list,
    index as number,
    count as number,
    replaceWith as list
) as list
```

**Example:**

```powerquery
List.ReplaceRange({1, 9, 9, 4}, 1, 2, {2, 3})
```

Result: `{1, 2, 3, 4}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-replacerange)

### List.ReplaceValue

Replaces one value throughout a list.

```powerquery
List.ReplaceValue(
    list as list,
    oldValue as any,
    newValue as any,
    replacer as function
) as list
```

**Example:**

```powerquery
List.ReplaceValue({"a-b", "c-d"}, "-", "/", Replacer.ReplaceText)
```

Result: `{"a/b", "c/d"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-replacevalue)

### List.Reverse

Reverses the order.

```powerquery
List.Reverse(list as list) as list
```

**Example:**

```powerquery
List.Reverse({1, 2, 3})
```

Result: `{3, 2, 1}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-reverse)

### List.Select

Items that meet a condition.

```powerquery
List.Select(list as list, selection as function) as list
```

**Example:**

```powerquery
List.Select({3, 9, 2}, each _ > 2)
```

Result: `{3, 9}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-select)

### List.Single

The only item. Gives an error if there isn't exactly one.

```powerquery
List.Single(list as list) as any
```

**Example:**

```powerquery
List.Single({"Tea"})
```

Result: `"Tea"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-single)

### List.SingleOrDefault

The only item, or a default if empty. Gives an error if there's more than one.

```powerquery
List.SingleOrDefault(list as list, optional default as any) as any
```

**Example:**

```powerquery
List.SingleOrDefault({}, "None")
```

Result: `"None"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-singleordefault)

### List.Skip

Drops the first items. Like List.RemoveFirstN.

```powerquery
List.Skip(list as list, optional countOrCondition as any) as list
```

**Example:**

```powerquery
List.Skip({1, 2, 3}, 2)
```

Result: `{3}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-skip)

### List.Sort

Sorts a list.

```powerquery
List.Sort(list as list, optional comparisonCriteria as any) as list
```

**Example:**

```powerquery
List.Sort({3, 9, 2}, Order.Descending)
```

Result: `{9, 3, 2}`.

- **Values:** [Order.Type](enumerations.md#ordertype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-sort)

### List.Split

Splits a list into smaller lists of a set size.

```powerquery
List.Split(list as list, pageSize as number) as list
```

**Example:**

```powerquery
List.Split({1, 2, 3, 4, 5}, 2)
```

Result: `{{1, 2}, {3, 4}, {5}}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-split)

### List.StandardDeviation

Sample standard deviation.

```powerquery
List.StandardDeviation(numbersList as list) as nullable number
```

**Example:**

```powerquery
List.StandardDeviation({2, 4, 6})
```

Result: `2`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-standarddeviation)

### List.Sum

Adds up the items, skipping nulls.

```powerquery
List.Sum(list as list, optional precision as nullable number) as any
```

**Example:**

```powerquery
List.Sum({1, 2, null, 3})
```

Result: `6`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-sum)

### List.Times

List of times from a start, count and step.

```powerquery
List.Times(
    start as time,
    count as number,
    step as duration
) as list
```

**Example:**

```powerquery
List.Times(#time(9, 0, 0), 3, #duration(0, 0, 30, 0))
```

Result: `{09:00:00, 09:30:00, 10:00:00}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-times)

### List.Transform

Applies a function to every item.

```powerquery
List.Transform(list as list, transform as function) as list
```

**Example:**

```powerquery
List.Transform({1, 2, 3}, each _ * 10)
```

Result: `{10, 20, 30}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-transform)

### List.TransformMany

Turns each item into several, then combines each pair.

```powerquery
List.TransformMany(
    list as list,
    collectionTransform as function,
    resultTransform as function
) as list
```

**Example:**

```powerquery
List.TransformMany({1, 2}, each {_, _ * 10}, (x, y) => x + y)
```

Result: `{2, 11, 4, 22}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-transformmany)

### List.Union

Items from all lists combined, matching up duplicates.

```powerquery
List.Union(lists as list, optional equationCriteria as any) as list
```

**Example:**

```powerquery
List.Union({{1, 2}, {2, 3}})
```

Result: `{1, 2, 3}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-union)

### List.Zip

Pairs up items from several lists by position.

```powerquery
List.Zip(lists as list) as list
```

**Example:**

```powerquery
List.Zip({{1, 2}, {"a", "b"}})
```

Result: `{{1, "a"}, {2, "b"}}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/list-zip)
