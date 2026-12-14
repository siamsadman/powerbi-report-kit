# Power Query: loading data

`optional` means you can leave the argument out. `nullable` means it can be null.

### AccessControlEntry.ConditionToIdentities

Turns an access condition into the list of identities it allows.

```powerquery
AccessControlEntry.ConditionToIdentities(identityProvider as function, condition as function) as list
```

- [Page](https://learn.microsoft.com/en-us/powerquery-m/accesscontrolentry-conditiontoidentities)

### Access.Database

Tables in a Microsoft Access file.

```powerquery
Access.Database(database as binary, optional options as nullable record) as table
```

**Example:**

```powerquery
Access.Database(File.Contents("C:\Data\shop.accdb"))
```

Syntax checked, not run.

- **Options:** `CreateNavigationProperties`, `NavigationPropertyNameGenerator`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/access-database)

### ActiveDirectory.Domains

Active Directory domains in a forest.

```powerquery
ActiveDirectory.Domains(optional forestRootDomainName as nullable text) as table
```

**Example:**

```powerquery
ActiveDirectory.Domains()
```

Syntax checked, not run.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/activedirectory-domains)

### AdobeAnalytics.Cubes

Adobe Analytics report suites.

```powerquery
AdobeAnalytics.Cubes(optional options as nullable record) as table
```

**Example:**

```powerquery
AdobeAnalytics.Cubes([Implementation = "2.0"])
```

Syntax checked, not run.

- **Options:** `HierarchicalNavigation`, `MaxRetryCount`, `RetryInterval`, `Implementation`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/adobeanalytics-cubes)

### AdoDotNet.DataSource

Tables from any source with an ADO.NET driver.

```powerquery
AdoDotNet.DataSource(
    providerName as text,
    connectionString as any,
    optional options as nullable record
) as table
```

**Example:**

```powerquery
AdoDotNet.DataSource("System.Data.SqlClient", "data source=myserver;initial catalog=Shop")
```

Syntax checked, not run.

- **Options:** `CommandTimeout`, `SqlCompatibleWindowsAuth`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/adodotnet-datasource)

### AdoDotNet.Query

Runs a query through an ADO.NET driver.

```powerquery
AdoDotNet.Query(
    providerName as text,
    connectionString as any,
    query as text,
    optional options as nullable record
) as table
```

**Example:**

```powerquery
AdoDotNet.Query("System.Data.SqlClient", "data source=myserver;initial catalog=Shop", "select * from Sales")
```

Syntax checked, not run.

- **Options:** `CommandTimeout`, `SqlCompatibleWindowsAuth`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/adodotnet-query)

### AnalysisServices.Database

Cubes or tables in one Analysis Services database.

```powerquery
AnalysisServices.Database(
    server as text,
    database as text,
    optional options as nullable record
) as table
```

**Example:**

```powerquery
AnalysisServices.Database("myserver", "Shop", [Query = "EVALUATE Sales"])
```

Syntax checked, not run.

- **Options:** `Query`, `TypedMeasureColumns`, `Culture`, `CommandTimeout`, `ConnectionTimeout`, `SubQueries`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/analysisservices-database)

### AnalysisServices.Databases

Databases on an Analysis Services server.

```powerquery
AnalysisServices.Databases(server as text, optional options as nullable record) as table
```

**Example:**

```powerquery
AnalysisServices.Databases("myserver")
```

Syntax checked, not run.

- **Options:** `TypedMeasureColumns`, `Culture`, `CommandTimeout`, `ConnectionTimeout`, `SubQueries`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/analysisservices-databases)

### Arrow.Document

Reads an Apache Arrow file as a table.

```powerquery
Arrow.Document(binary as binary, optional options as nullable record) as any
```

**Example:**

```powerquery
Arrow.Document(File.Contents("C:\Data\sales.arrow"))
```

Not run on a file. It can't read what `Arrow.ToBinary` makes: trying froze a refresh in Desktop. Use `Arrow.FromBinary` for that.

- Arguments taken from Power BI Desktop; the Microsoft page leaves them out.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/arrow-document)

### Arrow.FromBinary

Reads an Arrow data stream as a table.

```powerquery
Arrow.FromBinary(binary as binary, optional options as nullable record) as any
```

**Example:**

```powerquery
Arrow.FromBinary(Arrow.ToBinary(P))
```

Returns a table, 2 rows: `[Item = "Tea", Price = 3]`; `[Item = "Cake", Price = 4]`.

- Arguments taken from Power BI Desktop; the Microsoft page leaves them out.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/arrow-frombinary)

### Arrow.ToBinary

Writes a table as an Arrow data stream.

```powerquery
Arrow.ToBinary(table as table, optional options as nullable record) as any
```

**Example:**

```powerquery
Binary.Length(Arrow.ToBinary(P)) > 0
```

Result: `true`.

- Arguments taken from Power BI Desktop; the Microsoft page leaves them out.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/arrow-tobinary)

### AzureStorage.BlobContents

One blob from Azure Blob Storage.

```powerquery
AzureStorage.BlobContents(url as text, optional options as nullable record) as binary
```

**Example:**

```powerquery
AzureStorage.BlobContents("https://myaccount.blob.core.windows.net/data/sales.csv")
```

Syntax checked, not run.

- **Options:** `BlockSize`, `RequestSize`, `ConcurrentRequests`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/azurestorage-blobcontents)

### AzureStorage.Blobs

Containers and blobs in an Azure storage account.

```powerquery
AzureStorage.Blobs(account as text, optional options as nullable record) as table
```

**Example:**

```powerquery
AzureStorage.Blobs("myaccount")
```

Syntax checked, not run.

- **Options:** `BlockSize`, `RequestSize`, `ConcurrentRequests`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/azurestorage-blobs)

### AzureStorage.DataLake

Files in Azure Data Lake Storage.

```powerquery
AzureStorage.DataLake(endpoint as text, optional options as nullable record) as table
```

**Example:**

```powerquery
AzureStorage.DataLake("https://myaccount.dfs.core.windows.net/data")
```

Syntax checked, not run.

- **Options:** `BlockSize`, `RequestSize`, `ConcurrentRequests`, `HierarchicalNavigation`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/azurestorage-datalake)

### AzureStorage.DataLakeContents

One file from Azure Data Lake Storage.

```powerquery
AzureStorage.DataLakeContents(url as text, optional options as nullable record) as binary
```

**Example:**

```powerquery
AzureStorage.DataLakeContents("https://myaccount.dfs.core.windows.net/data/sales.csv")
```

Syntax checked, not run.

- **Options:** `BlockSize`, `RequestSize`, `ConcurrentRequests`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/azurestorage-datalakecontents)

### AzureStorage.Tables

Tables in Azure Table Storage.

```powerquery
AzureStorage.Tables(account as text, optional options as nullable record) as table
```

**Example:**

```powerquery
AzureStorage.Tables("myaccount")
```

Syntax checked, not run.

- **Options:** `Timeout`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/azurestorage-tables)

### Cdm.Contents

Common Data Model contents. The page says it's unavailable in the current context.

```powerquery
Cdm.Contents(table as table) as table
```

- [Page](https://learn.microsoft.com/en-us/powerquery-m/cdm-contents)

### Csv.Document

Reads a CSV or other delimited text file as a table.

```powerquery
Csv.Document(
    source as any,
    optional columns as any,
    optional delimiter as any,
    optional extraValues as nullable number,
    optional encoding as nullable number
) as table
```

**Example:**

```powerquery
Csv.Document("Item,Qty#(lf)Tea,2")
```

Returns a table, 2 rows: `[Column1 = "Item", Column2 = "Qty"]`; `[Column1 = "Tea", Column2 = "2"]`.

- **Options:** `Delimiter`, `Columns`, `Encoding`, `CsvStyle`, `QuoteStyle`, `IncludeByteOrderMark`, `ExtraValues`.
- **Values:** [ExtraValues.Type](enumerations.md#extravaluestype), [CsvStyle.Type](enumerations.md#csvstyletype), [QuoteStyle.Type](enumerations.md#quotestyletype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/csv-document)

### Cube.AddAndExpandDimensionColumn

Adds a dimension to a cube query and expands its attributes as columns.

```powerquery
Cube.AddAndExpandDimensionColumn(
    cube as table,
    dimensionSelector as any,
    attributeNames as list,
    optional newColumnNames as any
) as table
```

**Example:**

```powerquery
Cube.Transform(cube, {{Cube.AddAndExpandDimensionColumn, "[Calendar]", {"[Calendar].[Year].[Year]"}, {"Year"}}})
```

Not checked or run: it needs a cube.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/cube-addandexpanddimensioncolumn)

### Cube.AddMeasureColumn

Adds a measure to a cube query as a column.

```powerquery
Cube.AddMeasureColumn(
    cube as table,
    column as text,
    measureSelector as any
) as table
```

**Example:**

```powerquery
Cube.Transform(cube, {{Cube.AddMeasureColumn, "Revenue", "[Measures].[Revenue]"}})
```

Not checked or run: it needs a cube.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/cube-addmeasurecolumn)

### Cube.ApplyParameter

Sets a parameter on a cube.

```powerquery
Cube.ApplyParameter(
    cube as table,
    parameter as any,
    optional arguments as nullable list
) as table
```

- [Page](https://learn.microsoft.com/en-us/powerquery-m/cube-applyparameter)

### Cube.AttributeMemberId

Unique ID of a cube member.

```powerquery
Cube.AttributeMemberId(attribute as any) as any
```

- [Page](https://learn.microsoft.com/en-us/powerquery-m/cube-attributememberid)

### Cube.AttributeMemberProperty

A property of a dimension attribute.

```powerquery
Cube.AttributeMemberProperty(attribute as any, propertyName as text) as any
```

- [Page](https://learn.microsoft.com/en-us/powerquery-m/cube-attributememberproperty)

### Cube.CollapseAndRemoveColumns

Removes attributes from a cube query and totals at the coarser level.

```powerquery
Cube.CollapseAndRemoveColumns(cube as table, columnNames as list) as table
```

**Example:**

```powerquery
Cube.Transform(cube, {{Cube.CollapseAndRemoveColumns, {"Year"}}})
```

Not checked or run: it needs a cube.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/cube-collapseandremovecolumns)

### Cube.Dimensions

Dimensions available in a cube.

```powerquery
Cube.Dimensions(cube as table) as table
```

**Example:**

```powerquery
Cube.Dimensions(AnalysisServices.Database("myserver", "Shop"))
```

Syntax checked, not run.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/cube-dimensions)

### Cube.DisplayFolders

Display folders of a cube, as nested tables.

```powerquery
Cube.DisplayFolders(cube as table) as table
```

**Example:**

```powerquery
Cube.DisplayFolders(AnalysisServices.Database("myserver", "Shop"))
```

Syntax checked, not run.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/cube-displayfolders)

### Cube.MeasureProperties

Properties available for the measures in a cube query.

```powerquery
Cube.MeasureProperties(cube as table) as table
```

- [Page](https://learn.microsoft.com/en-us/powerquery-m/cube-measureproperties)

### Cube.MeasureProperty

One property of a measure.

```powerquery
Cube.MeasureProperty(measure as any, propertyName as text) as any
```

- [Page](https://learn.microsoft.com/en-us/powerquery-m/cube-measureproperty)

### Cube.Measures

Measures available in a cube.

```powerquery
Cube.Measures(cube as any) as table
```

**Example:**

```powerquery
Cube.Measures(AnalysisServices.Database("myserver", "Shop"))
```

Syntax checked, not run.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/cube-measures)

### Cube.Parameters

Parameters a cube accepts.

```powerquery
Cube.Parameters(cube as table) as table
```

**Example:**

```powerquery
Cube.Parameters(AnalysisServices.Database("myserver", "Shop"))
```

Syntax checked, not run.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/cube-parameters)

### Cube.Properties

Properties available for the dimensions in a cube query.

```powerquery
Cube.Properties(cube as table) as table
```

**Example:**

```powerquery
Cube.Properties(AnalysisServices.Database("myserver", "Shop"))
```

Syntax checked, not run.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/cube-properties)

### Cube.PropertyKey

Key of a cube property.

```powerquery
Cube.PropertyKey(property as any) as any
```

- [Page](https://learn.microsoft.com/en-us/powerquery-m/cube-propertykey)

### Cube.ReplaceDimensions

Replaces the list of dimensions a cube reports.

```powerquery
Cube.ReplaceDimensions(cube as table, dimensions as any) as table
```

- [Page](https://learn.microsoft.com/en-us/powerquery-m/cube-replacedimensions)

### Cube.Transform

Applies a list of cube steps in one go.

```powerquery
Cube.Transform(cube as table, transforms as list) as table
```

**Example:**

```powerquery
Cube.Transform(AnalysisServices.Database("myserver", "Shop"){[Id = "Model"]}[Data]{[Id = "Model"]}[Data], {{Cube.AddAndExpandDimensionColumn, "[Calendar]", {"[Calendar].[Year].[Year]"}, {"Year"}}, {Cube.AddMeasureColumn, "Revenue", "[Measures].[Revenue]"}})
```

Not checked or run: it needs a cube.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/cube-transform)

### DB2.Database

Tables and views in an IBM Db2 database.

```powerquery
DB2.Database(
    server as text,
    database as text,
    optional options as nullable record
) as table
```

**Example:**

```powerquery
DB2.Database("myserver", "SHOP")
```

Syntax checked, not run.

- **Options:** `CreateNavigationProperties`, `NavigationPropertyNameGenerator`, `Query`, `CommandTimeout`, `ConnectionTimeout`, `HierarchicalNavigation`, `Implementation`, `BinaryCodePage`, `PackageCollection`, `UseDb2ConnectGateway`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/db2-database)

### DeltaLake.Metadata

Log entries of a Delta Lake table.

```powerquery
DeltaLake.Metadata(table as table) as table
```

**Example:**

```powerquery
DeltaLake.Metadata(AzureStorage.DataLake("https://myaccount.dfs.core.windows.net/data/sales"))
```

Syntax checked, not run.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/deltalake-metadata)

### DeltaLake.Table

Reads a Delta Lake table.

```powerquery
DeltaLake.Table(directory as table, optional options as nullable record) as any
```

**Example:**

```powerquery
DeltaLake.Table(AzureStorage.DataLake("https://myaccount.dfs.core.windows.net/data/sales"))
```

Syntax checked, not run.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/deltalake-table)

### Essbase.Cubes

Cubes on an Oracle Essbase server.

```powerquery
Essbase.Cubes(url as text, optional options as nullable record) as table
```

**Example:**

```powerquery
Essbase.Cubes("http://myserver:9000/aps/XMLA")
```

Syntax checked, not run.

- **Options:** `CommandTimeout`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/essbase-cubes)

### Excel.CurrentWorkbook

Tables and named ranges in the workbook running the query. Excel only.

```powerquery
Excel.CurrentWorkbook() as table
```

**Example:**

```powerquery
Excel.CurrentWorkbook(){[Name = "Sales"]}[Content]
```

Syntax checked, not run.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/excel-currentworkbook)

### Excel.Workbook

Sheets, tables and named ranges in an Excel file. Use with File.Contents.

```powerquery
Excel.Workbook(
    workbook as binary,
    optional useHeaders as any,
    optional delayTypes as nullable logical
) as table
```

**Example:**

```powerquery
Excel.Workbook(File.Contents(Folder & "\regions.xlsx"), null, true)[[Name], [Kind]]
```

Returns a table, 1 row: `[Name = "Regions", Kind = "Sheet"]`.

- **Options:** `UseHeaders`, `DelayTypes`, `InferSheetDimensions`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/excel-workbook)

### Exchange.Contents

Mail, calendar and contacts from a Microsoft Exchange mailbox.

```powerquery
Exchange.Contents(optional mailboxAddress as nullable text) as table
```

**Example:**

```powerquery
Exchange.Contents("name@example.com")
```

Syntax checked, not run.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/exchange-contents)

### FabricAI.Prompt

Sends a prompt and data to an AI model and returns its answer.

```powerquery
FabricAI.Prompt(input as text, optional context as any) as text
```

- [Page](https://learn.microsoft.com/en-us/powerquery-m/fabricai-prompt)

### File.Contents

Reads a file from disk as binary. Wrap it in Excel.Workbook, Csv.Document and so on.

```powerquery
File.Contents(path as text, optional options as nullable record) as binary
```

**Example:**

```powerquery
Binary.Length(File.Contents(Folder & "\sales.csv")) > 0
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/file-contents)

### Folder.Contents

Files and folders directly inside a folder.

```powerquery
Folder.Contents(path as text, optional options as nullable record) as table
```

**Example:**

```powerquery
Folder.Contents(Folder)[[Name], [Extension]]
```

Returns a table, 3 rows: `[Name = "monthly", Extension = ""]`; `[Name = "regions.xlsx", Extension = ".xlsx"]`; `[Name = "sales.csv", Extension = ".csv"]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/folder-contents)

### Folder.Files

All files in a folder and its subfolders. Used to combine many files.

```powerquery
Folder.Files(path as text, optional options as nullable record) as table
```

**Example:**

```powerquery
Folder.Files(Folder & "\monthly")[[Name], [Extension]]
```

Returns a table, 3 rows: `[Name = "2025-01.csv", Extension = ".csv"]`; `[Name = "2025-02.csv", Extension = ".csv"]`; `[Name = "2025-03.csv", Extension = ".csv"]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/folder-files)

### GoogleAnalytics.Accounts

Google Analytics accounts you can open.

```powerquery
GoogleAnalytics.Accounts(optional options as nullable record) as table
```

**Example:**

```powerquery
GoogleAnalytics.Accounts([Implementation = "2.0"])
```

Syntax checked, not run.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/googleanalytics-accounts)

### Hdfs.Contents

Files and folders in one Hadoop folder.

```powerquery
Hdfs.Contents(url as text) as table
```

**Example:**

```powerquery
Hdfs.Contents("http://myserver:50070/data")
```

Syntax checked, not run.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/hdfs-contents)

### Hdfs.Files

All files in a Hadoop folder and its subfolders.

```powerquery
Hdfs.Files(url as text) as table
```

**Example:**

```powerquery
Hdfs.Files("http://myserver:50070/data")
```

Syntax checked, not run.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/hdfs-files)

### HdInsight.Containers

Containers in an HDInsight storage account.

```powerquery
HdInsight.Containers(account as text) as table
```

**Example:**

```powerquery
HdInsight.Containers("myaccount")
```

Syntax checked, not run.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/hdinsight-containers)

### HdInsight.Contents

Containers in an HDInsight storage account.

```powerquery
HdInsight.Contents(account as text) as table
```

**Example:**

```powerquery
HdInsight.Contents("myaccount")
```

Syntax checked, not run.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/hdinsight-contents)

### HdInsight.Files

Files in an HDInsight container.

```powerquery
HdInsight.Files(account as text, containerName as text) as table
```

**Example:**

```powerquery
HdInsight.Files("myaccount", "mycontainer")
```

Syntax checked, not run.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/hdinsight-files)

### Html.Table

Picks data out of HTML with CSS selectors.

```powerquery
Html.Table(
    html as any,
    columnNameSelectorPairs as list,
    optional options as nullable record
) as table
```

**Example:**

```powerquery
Html.Table("<ul><li>Tea</li><li>Cake</li></ul>", {{"Item", "li"}}, [RowSelector = "li"])
```

Returns a table, 2 rows: `[Item = "Tea"]`; `[Item = "Cake"]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/html-table)

### Identity.From

Creates an identity value.

```powerquery
Identity.From(identityProvider as function, value as any) as record
```

**Example:**

```powerquery
Identity.From(IdentityProvider.Default, "someone")
```

Result: `[IdentityProvider = function, Token = "someone"]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/identity-from)

### Identity.IsMemberOf

True if an identity belongs to a group of identities.

```powerquery
Identity.IsMemberOf(identity as record, collection as record) as logical
```

- [Page](https://learn.microsoft.com/en-us/powerquery-m/identity-ismemberof)

### IdentityProvider.Default

Default identity provider of the host program.

```powerquery
IdentityProvider.Default() as any
```

**Example:**

```powerquery
Value.Is(IdentityProvider.Default, type function)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/identityprovider-default)

### Informix.Database

Tables and views in an Informix database.

```powerquery
Informix.Database(
    server as text,
    database as text,
    optional options as nullable record
) as table
```

**Example:**

```powerquery
Informix.Database("myserver", "shop")
```

Syntax checked, not run.

- **Options:** `CreateNavigationProperties`, `NavigationPropertyNameGenerator`, `Query`, `CommandTimeout`, `ConnectionTimeout`, `HierarchicalNavigation`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/informix-database)

### Json.Document

Reads JSON text or a JSON file into lists and records.

```powerquery
Json.Document(jsonText as any, optional encoding as nullable number) as any
```

**Example:**

```powerquery
Json.Document("{""Item"": ""Tea"", ""Qty"": 2}")
```

Result: `[Item = "Tea", Qty = 2]`.

- **Values:** [TextEncoding.Type](enumerations.md#textencodingtype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/json-document)

### Json.FromValue

Turns a value into JSON, as binary. Use Text.FromBinary to read it as text.

```powerquery
Json.FromValue(value as any, optional encoding as nullable number) as binary
```

**Example:**

```powerquery
Text.FromBinary(Json.FromValue([Item = "Tea", Qty = 2]))
```

Result: `"{"Item":"Tea","Qty":2}"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/json-fromvalue)

### Json.SchemaFromType

Makes a JSON Schema from an M type.

```powerquery
Json.SchemaFromType(type as type, optional options as nullable record) as record
```

**Example:**

```powerquery
Json.SchemaFromType(type [Item = text])
```

Result: `[$schema = "https://json-schema.org/draft/2020-12/schema", type = "object", properties = [Item = [type = "string"]], required = {"Item"}, additionalProperties = false]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/json-schemafromtype)

### MySQL.Database

Tables and views in a MySQL database.

```powerquery
MySQL.Database(
    server as text,
    database as text,
    optional options as nullable record
) as table
```

**Example:**

```powerquery
MySQL.Database("myserver", "shop")
```

Syntax checked, not run.

- **Options:** `Encoding`, `CreateNavigationProperties`, `NavigationPropertyNameGenerator`, `Query`, `CommandTimeout`, `ConnectionTimeout`, `TreatTinyAsBoolean`, `OldGuids`, `ReturnSingleDatabase`, `HierarchicalNavigation`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/mysql-database)

### OData.Feed

Tables from an OData service.

```powerquery
OData.Feed(
    serviceUri as text,
    optional headers as nullable record,
    optional options as any
) as any
```

**Example:**

```powerquery
OData.Feed("https://example.com/odata", null, [Implementation = "2.0"])
```

Syntax checked, not run.

- **Options:** `Query`, `Headers`, `ExcludedFromCacheKey`, `ApiKeyName`, `Timeout`, `EnableBatch`, `MaxUriLength`, `Concurrent`, `ODataVersion`, `FunctionOverloads`, `MoreColumns`, `IncludeAnnotations`, `IncludeMetadataAnnotations`, `OmitValues`, `Implementation`.
- **Values:** [ODataOmitValues.Type](enumerations.md#odataomitvaluestype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/odata-feed)

### Odbc.DataSource

Tables from any source with an ODBC driver.

```powerquery
Odbc.DataSource(connectionString as any, optional options as nullable record) as table
```

**Example:**

```powerquery
Odbc.DataSource("dsn=Shop")
```

Syntax checked, not run.

- **Options:** `CreateNavigationProperties`, `HierarchicalNavigation`, `ConnectionTimeout`, `CommandTimeout`, `SqlCompatibleWindowsAuth`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/odbc-datasource)

### Odbc.InferOptions

Tries to work out what SQL an ODBC driver supports.

```powerquery
Odbc.InferOptions(connectionString as any) as record
```

- [Page](https://learn.microsoft.com/en-us/powerquery-m/odbc-inferoptions)

### Odbc.Query

Runs a query through an ODBC driver.

```powerquery
Odbc.Query(
    connectionString as any,
    query as text,
    optional options as nullable record
) as table
```

**Example:**

```powerquery
Odbc.Query("dsn=Shop", "select * from Sales")
```

Syntax checked, not run.

- **Options:** `ConnectionTimeout`, `CommandTimeout`, `SqlCompatibleWindowsAuth`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/odbc-query)

### OleDb.DataSource

Tables from any source with an OLE DB driver.

```powerquery
OleDb.DataSource(connectionString as any, optional options as nullable record) as table
```

**Example:**

```powerquery
OleDb.DataSource("provider=MSOLEDBSQL;data source=myserver")
```

Syntax checked, not run.

- **Options:** `CreateNavigationProperties`, `NavigationPropertyNameGenerator`, `Query`, `HierarchicalNavigation`, `ConnectionTimeout`, `CommandTimeout`, `SqlCompatibleWindowsAuth`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/oledb-datasource)

### OleDb.Query

Runs a query through an OLE DB driver.

```powerquery
OleDb.Query(
    connectionString as any,
    query as text,
    optional options as nullable record
) as table
```

**Example:**

```powerquery
OleDb.Query("provider=MSOLEDBSQL;data source=myserver", "select * from Sales")
```

Syntax checked, not run.

- **Options:** `ConnectionTimeout`, `CommandTimeout`, `SqlCompatibleWindowsAuth`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/oledb-query)

### Oracle.Database

Tables and views in an Oracle database.

```powerquery
Oracle.Database(server as text, optional options as nullable record) as table
```

**Example:**

```powerquery
Oracle.Database("myserver:1521/SHOP", [HierarchicalNavigation = true])
```

Syntax checked, not run.

- **Options:** `CreateNavigationProperties`, `NavigationPropertyNameGenerator`, `Query`, `CommandTimeout`, `ConnectionTimeout`, `HierarchicalNavigation`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/oracle-database)

### Pdf.Tables

Tables found in a PDF file.

```powerquery
Pdf.Tables(pdf as binary, optional options as nullable record) as table
```

**Example:**

```powerquery
Pdf.Tables(File.Contents("C:\Data\prices.pdf"), [Implementation = "1.3"])
```

Syntax checked, not run.

- **Options:** `Implementation`, `StartPage`, `EndPage`, `MultiPageTables`, `EnforceBorderLines`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/pdf-tables)

### PostgreSQL.Database

Tables and views in a PostgreSQL database.

```powerquery
PostgreSQL.Database(
    server as text,
    database as text,
    optional options as nullable record
) as table
```

**Example:**

```powerquery
PostgreSQL.Database("myserver", "shop")
```

Syntax checked, not run.

- **Options:** `CreateNavigationProperties`, `NavigationPropertyNameGenerator`, `Query`, `CommandTimeout`, `ConnectionTimeout`, `HierarchicalNavigation`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/postgresql-database)

### RData.FromBinary

Data frames in an R data file.

```powerquery
RData.FromBinary(stream as binary) as any
```

**Example:**

```powerquery
RData.FromBinary(File.Contents("C:\Data\sales.rda"))
```

Syntax checked, not run.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/rdata-frombinary)

### Salesforce.Data

Objects in a Salesforce account.

```powerquery
Salesforce.Data(optional loginUrl as any, optional options as nullable record) as table
```

**Example:**

```powerquery
Salesforce.Data("https://login.salesforce.com", [ApiVersion = 48])
```

Syntax checked, not run.

- **Options:** `CreateNavigationProperties`, `ApiVersion`, `Timeout`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/salesforce-data)

### Salesforce.Reports

Reports in a Salesforce account.

```powerquery
Salesforce.Reports(optional loginUrl as nullable text, optional options as nullable record) as table
```

**Example:**

```powerquery
Salesforce.Reports("https://login.salesforce.com")
```

Syntax checked, not run.

- **Options:** `ApiVersion`, `Timeout`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/salesforce-reports)

### SapBusinessWarehouse.Cubes

InfoCubes and queries in SAP Business Warehouse.

```powerquery
SapBusinessWarehouse.Cubes(
    server as text,
    systemNumberOrSystemId as text,
    clientId as text,
    optional optionsOrLogonGroup as any,
    optional options as nullable record
) as table
```

**Example:**

```powerquery
SapBusinessWarehouse.Cubes("myserver", "00", "837")
```

Syntax checked, not run.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/sapbusinesswarehouse-cubes)

### SapHana.Database

Packages in an SAP HANA database.

```powerquery
SapHana.Database(server as text, optional options as nullable record) as table
```

**Example:**

```powerquery
SapHana.Database("myserver:30015")
```

Syntax checked, not run.

- **Options:** `Query`, `Distribution`, `Implementation`, `EnableColumnBinding`, `ConnectionTimeout`, `CommandTimeout`.
- **Values:** [SapHanaDistribution.Type](enumerations.md#saphanadistributiontype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/saphana-database)

### SharePoint.Contents

Files and folders of a SharePoint site, level by level.

```powerquery
SharePoint.Contents(url as text, optional options as nullable record) as table
```

**Example:**

```powerquery
SharePoint.Contents("https://example.sharepoint.com/sites/Sales", [ApiVersion = 15])
```

Syntax checked, not run.

- **Options:** `ApiVersion`, `Implementation`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/sharepoint-contents)

### SharePoint.Files

All files in a SharePoint site, subfolders included. Give the site address, not a folder.

```powerquery
SharePoint.Files(url as text, optional options as nullable record) as table
```

**Example:**

```powerquery
Table.SelectRows(SharePoint.Files("https://example.sharepoint.com/sites/Sales", [ApiVersion = 15]), each [Name] = "sales.csv")
```

Syntax checked, not run.

- **Options:** `ApiVersion`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/sharepoint-files)

### SharePoint.Tables

Lists in a SharePoint site.

```powerquery
SharePoint.Tables(url as text, optional options as nullable record) as table
```

**Example:**

```powerquery
SharePoint.Tables("https://example.sharepoint.com/sites/Sales", [ApiVersion = 15])
```

Syntax checked, not run.

- **Options:** `ApiVersion`, `Implementation`, `ViewMode`, `DisableAppendNoteColumns`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/sharepoint-tables)

### Soda.Feed

Data from a SODA 2.0 web service, used by open-data sites.

```powerquery
Soda.Feed(url as text) as table
```

**Example:**

```powerquery
Soda.Feed("https://example.com/resource/abcd-1234.csv")
```

Syntax checked, not run.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/soda-feed)

### Sql.Database

Tables, views and functions in one SQL Server database.

```powerquery
Sql.Database(
    server as text,
    database as text,
    optional options as nullable record
) as table
```

**Example:**

```powerquery
Sql.Database("myserver", "Shop"){[Schema = "dbo", Item = "Sales"]}[Data]
```

Syntax checked, not run.

- **Options:** `Query`, `CreateNavigationProperties`, `NavigationPropertyNameGenerator`, `MaxDegreeOfParallelism`, `CommandTimeout`, `ConnectionTimeout`, `HierarchicalNavigation`, `MultiSubnetFailover`, `UnsafeTypeConversions`, `ContextInfo`, `OmitSRID`, `EnableCrossDatabaseFolding`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/sql-database)

### Sql.Databases

Databases on a SQL Server.

```powerquery
Sql.Databases(server as text, optional options as nullable record) as table
```

**Example:**

```powerquery
Sql.Databases("myserver"){[Name = "Shop"]}[Data]
```

Syntax checked, not run.

- **Options:** `CreateNavigationProperties`, `NavigationPropertyNameGenerator`, `MaxDegreeOfParallelism`, `CommandTimeout`, `ConnectionTimeout`, `HierarchicalNavigation`, `MultiSubnetFailover`, `UnsafeTypeConversions`, `ContextInfo`, `OmitSRID`, `EnableCrossDatabaseFolding`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/sql-databases)

### Sybase.Database

Tables and views in a Sybase database.

```powerquery
Sybase.Database(
    server as text,
    database as text,
    optional options as nullable record
) as table
```

**Example:**

```powerquery
Sybase.Database("myserver", "shop")
```

Syntax checked, not run.

- **Options:** `CreateNavigationProperties`, `NavigationPropertyNameGenerator`, `Query`, `CommandTimeout`, `ConnectionTimeout`, `HierarchicalNavigation`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/sybase-database)

### Teradata.Database

Tables and views in a Teradata database.

```powerquery
Teradata.Database(server as text, optional options as nullable record) as table
```

**Example:**

```powerquery
Teradata.Database("myserver")
```

Syntax checked, not run.

- **Options:** `CreateNavigationProperties`, `NavigationPropertyNameGenerator`, `Query`, `CommandTimeout`, `ConnectionTimeout`, `HierarchicalNavigation`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/teradata-database)

### WebAction.Request

Creates an action that sends a web request when run.

```powerquery
WebAction.Request(
    method as text,
    url as text,
    optional options as nullable record
) as action
```

- **Options:** `Query`, `ApiKeyName`, `Headers`, `Timeout`, `ExcludedFromCacheKey`, `IsRetry`, `ManualStatusHandling`, `RelativePath`, `Content`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/webaction-request)

### Web.BrowserContents

HTML of a page after a browser has loaded it, scripts included.

```powerquery
Web.BrowserContents(url as text, optional options as nullable record) as text
```

**Example:**

```powerquery
Web.BrowserContents("https://example.com/prices")
```

Syntax checked, not run.

- **Options:** `ApiKeyName`, `WaitFor`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/web-browsercontents)

### Web.Contents

Downloads a web address as binary. Used for files and APIs.

```powerquery
Web.Contents(url as text, optional options as nullable record) as binary
```

**Example:**

```powerquery
Json.Document(Web.Contents("https://example.com", [RelativePath = "api/sales", Query = [year = "2025"]]))
```

Syntax checked, not run.

- **Options:** `Query`, `ApiKeyName`, `Headers`, `Timeout`, `ExcludedFromCacheKey`, `IsRetry`, `ManualStatusHandling`, `RelativePath`, `Content`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/web-contents)

### Web.Headers

Response headers of a web address.

```powerquery
Web.Headers(url as text, optional options as nullable record) as record
```

**Example:**

```powerquery
Web.Headers("https://example.com/sales.csv")
```

Syntax checked, not run.

- **Options:** `Query`, `ApiKeyName`, `Headers`, `Timeout`, `ExcludedFromCacheKey`, `IsRetry`, `ManualStatusHandling`, `RelativePath`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/web-headers)

### Web.Page

Breaks an HTML page into its tables and parts.

```powerquery
Web.Page(html as any) as table
```

**Example:**

```powerquery
Table.RowCount(Web.Page("<table><tr><td>Tea</td></tr></table>"))
```

Result: `1`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/web-page)

### Xml.Document

Reads XML as a tree-shaped table.

```powerquery
Xml.Document(contents as any, optional encoding as nullable number) as table
```

**Example:**

```powerquery
Xml.Document("<item>Tea</item>")[[Name], [Value]]
```

Returns a table, 1 row: `[Name = "item", Value = "Tea"]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/xml-document)

### Xml.Tables

Reads XML as nested flat tables. Usually easier than Xml.Document.

```powerquery
Xml.Tables(
    contents as any,
    optional options as nullable record,
    optional encoding as nullable number
) as table
```

**Example:**

```powerquery
Xml.Tables("<shop><item><name>Tea</name></item><item><name>Cake</name></item></shop>"){0}[Table]
```

Returns a table, 2 rows: `[name = "Tea"]`; `[name = "Cake"]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/xml-tables)
