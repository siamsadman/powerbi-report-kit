# Power Query: option values

Fixed values that some functions accept. Use the name, such as `JoinKind.LeftOuter`, rather than the number.

### AccessControlKind.Type

Allow or deny access.

`AccessControlKind.Deny` (0), `AccessControlKind.Allow` (1).

[Page](https://learn.microsoft.com/en-us/powerquery-m/accesscontrolkind-type)

### BinaryEncoding.Type

How binary is written as text.

`BinaryEncoding.Base64` (0), `BinaryEncoding.Hex` (1).

[Page](https://learn.microsoft.com/en-us/powerquery-m/binaryencoding-type)

### BinaryOccurrence.Type

How often an item may appear in a binary group.

`BinaryOccurrence.Optional` (0), `BinaryOccurrence.Required` (1), `BinaryOccurrence.Repeating` (2).

[Page](https://learn.microsoft.com/en-us/powerquery-m/binaryoccurrence-type)

### BufferMode.Type

How data is loaded into memory.

`BufferMode.Eager` (1), `BufferMode.Delayed` (2).

[Page](https://learn.microsoft.com/en-us/powerquery-m/buffermode-type)

### ByteOrder.Type

Byte order.

`ByteOrder.LittleEndian` (0), `ByteOrder.BigEndian` (1).

[Page](https://learn.microsoft.com/en-us/powerquery-m/byteorder-type)

### Compression.Type

Compression method.

`Compression.None` (-1), `Compression.GZip` (0), `Compression.Deflate` (1), `Compression.Snappy` (2), `Compression.Brotli` (3), `Compression.LZ4` (4), `Compression.Zstandard` (5).

[Page](https://learn.microsoft.com/en-us/powerquery-m/compression-type)

### CsvStyle.Type

How quotes are treated in CSV files.

`CsvStyle.QuoteAfterDelimiter` (0), `CsvStyle.QuoteAlways` (1).

[Page](https://learn.microsoft.com/en-us/powerquery-m/csvstyle-type)

### Day.Type

Days of the week, used for "first day of week".

`Day.Sunday` (0), `Day.Monday` (1), `Day.Tuesday` (2), `Day.Wednesday` (3), `Day.Thursday` (4), `Day.Friday` (5), `Day.Saturday` (6).

[Page](https://learn.microsoft.com/en-us/powerquery-m/day-type)

### ExtraValues.Type

What to do with extra values in a row.

`ExtraValues.List` (0), `ExtraValues.Error` (1), `ExtraValues.Ignore` (2).

[Page](https://learn.microsoft.com/en-us/powerquery-m/extravalues-type)

### GroupKind.Type

Group all matching rows, or only neighbouring ones.

`GroupKind.Local` (0), `GroupKind.Global` (1).

[Page](https://learn.microsoft.com/en-us/powerquery-m/groupkind-type)

### JoinAlgorithm.Type

How a join is carried out.

`JoinAlgorithm.Dynamic` (0), `JoinAlgorithm.PairwiseHash` (1), `JoinAlgorithm.SortMerge` (2), `JoinAlgorithm.LeftHash` (3), `JoinAlgorithm.RightHash` (4), `JoinAlgorithm.LeftIndex` (5), `JoinAlgorithm.RightIndex` (6).

[Page](https://learn.microsoft.com/en-us/powerquery-m/joinalgorithm-type)

### JoinKind.Type

Kind of join.

`JoinKind.Inner` (0), `JoinKind.LeftOuter` (1), `JoinKind.RightOuter` (2), `JoinKind.FullOuter` (3), `JoinKind.LeftAnti` (4), `JoinKind.RightAnti` (5), `JoinKind.LeftSemi` (6), `JoinKind.RightSemi` (7).

[Page](https://learn.microsoft.com/en-us/powerquery-m/joinkind-type)

### JoinSide.Type

Left or right table of a join.

`JoinSide.Left` (0), `JoinSide.Right` (1).

[Page](https://learn.microsoft.com/en-us/powerquery-m/joinside-type)

### LimitClauseKind.Type

Kind of row limit a SQL dialect supports. For connector authors.

`LimitClauseKind.None` (0), `LimitClauseKind.Top` (1), `LimitClauseKind.LimitOffset` (2), `LimitClauseKind.Limit` (3), `LimitClauseKind.AnsiSql2008` (4).

[Page](https://learn.microsoft.com/en-us/powerquery-m/limitclausekind-type)

### MissingField.Type

What to do when a column or field is missing.

`MissingField.Error` (0), `MissingField.Ignore` (1), `MissingField.UseNull` (2).

[Page](https://learn.microsoft.com/en-us/powerquery-m/missingfield-type)

### Occurrence.Optional

Item appears zero or one time. A value of Occurrence.Type.

[Page](https://learn.microsoft.com/en-us/powerquery-m/occurrence-optional)

### Occurrence.Repeating

Item appears zero or more times. A value of Occurrence.Type.

[Page](https://learn.microsoft.com/en-us/powerquery-m/occurrence-repeating)

### Occurrence.Required

Item appears once. A value of Occurrence.Type.

[Page](https://learn.microsoft.com/en-us/powerquery-m/occurrence-required)

### Occurrence.Type

Which match to return, or how often an item appears.

`Occurrence.First` (0), `Occurrence.Last` (1), `Occurrence.All` (2).

[Page](https://learn.microsoft.com/en-us/powerquery-m/occurrence-type)

### ODataOmitValues.Type

Which values an OData service may leave out.

`ODataOmitValues.Nulls` ("nulls").

[Page](https://learn.microsoft.com/en-us/powerquery-m/odataomitvalues-type)

### Order.Type

Sort direction.

`Order.Ascending` (0), `Order.Descending` (1).

[Page](https://learn.microsoft.com/en-us/powerquery-m/order-type)

### PercentileMode.Type

Percentile method.

`PercentileMode.ExcelInc` (1), `PercentileMode.ExcelExc` (2), `PercentileMode.SqlDisc` (3), `PercentileMode.SqlCont` (4).

[Page](https://learn.microsoft.com/en-us/powerquery-m/percentilemode-type)

### Precision.Type

Number precision.

`Precision.Double` (0), `Precision.Decimal` (1).

[Page](https://learn.microsoft.com/en-us/powerquery-m/precision-type)

### QuoteStyle.Type

How quoted line breaks are treated.

`QuoteStyle.None` (0), `QuoteStyle.Csv` (1).

[Page](https://learn.microsoft.com/en-us/powerquery-m/quotestyle-type)

### RankKind.Type

How ties are ranked.

`RankKind.Competition` (0), `RankKind.Dense` (1), `RankKind.Ordinal` (2).

[Page](https://learn.microsoft.com/en-us/powerquery-m/rankkind-type)

### RelativePosition.Type

Whether to count from the start or the end.

`RelativePosition.FromStart` (0), `RelativePosition.FromEnd` (1).

[Page](https://learn.microsoft.com/en-us/powerquery-m/relativeposition-type)

### RoundingMode.Type

Which way to round a tie.

`RoundingMode.Up` (0), `RoundingMode.Down` (1), `RoundingMode.AwayFromZero` (2), `RoundingMode.TowardZero` (3), `RoundingMode.ToEven` (4).

[Page](https://learn.microsoft.com/en-us/powerquery-m/roundingmode-type)

### SapBusinessWarehouseExecutionMode.Type

How queries run on SAP Business Warehouse.

`SapBusinessWarehouseExecutionMode.BasXml` (64), `SapBusinessWarehouseExecutionMode.BasXmlGzip` (65), `SapBusinessWarehouseExecutionMode.DataStream` (66).

[Page](https://learn.microsoft.com/en-us/powerquery-m/sapbusinesswarehouseexecutionmode-type)

### SapHanaDistribution.Type

SAP HANA distribution options.

`SapHanaDistribution.Off` (0), `SapHanaDistribution.Connection` (1), `SapHanaDistribution.Statement` (2), `SapHanaDistribution.All` (3).

[Page](https://learn.microsoft.com/en-us/powerquery-m/saphanadistribution-type)

### SapHanaRangeOperator.Type

Range operators for SAP HANA parameters.

`SapHanaRangeOperator.GreaterThan` (0), `SapHanaRangeOperator.LessThan` (1), `SapHanaRangeOperator.GreaterThanOrEquals` (2), `SapHanaRangeOperator.LessThanOrEquals` (3), `SapHanaRangeOperator.Equals` (4), `SapHanaRangeOperator.NotEquals` (5), `SapHanaRangeOperator.Between` (6).

[Page](https://learn.microsoft.com/en-us/powerquery-m/saphanarangeoperator-type)

### TextEncoding.Type

Text encoding, such as UTF-8.

`TextEncoding.Utf16` (1200), `TextEncoding.Unicode` (1200), `TextEncoding.BigEndianUnicode` (1201), `TextEncoding.Windows` (1252), `TextEncoding.Ascii` (20127), `TextEncoding.Utf8` (65001).

[Page](https://learn.microsoft.com/en-us/powerquery-m/textencoding-type)

### TraceLevel.Type

Importance of a trace message.

`TraceLevel.Critical` (1), `TraceLevel.Error` (2), `TraceLevel.Warning` (4), `TraceLevel.Information` (8), `TraceLevel.Verbose` (16).

[Page](https://learn.microsoft.com/en-us/powerquery-m/tracelevel-type)

### WebMethod.Type

Type of web request.

`WebMethod.Delete` ("DELETE"), `WebMethod.Get` ("GET"), `WebMethod.Head` ("HEAD"), `WebMethod.Patch` ("PATCH"), `WebMethod.Post` ("POST"), `WebMethod.Put` ("PUT").

[Page](https://learn.microsoft.com/en-us/powerquery-m/webmethod-type)
