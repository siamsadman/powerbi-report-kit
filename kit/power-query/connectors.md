# Power Query: other connectors

Power BI Desktop 2.160 has 286 more functions that Microsoft's M reference doesn't list. Almost all connect to a particular service. These names and arguments were read from Desktop itself on 2026-12-13. None were used to load data here.

**Safest way to use one:** connect once with Get data in Desktop, save, and copy the code it writes. These can change between versions.

## Common ones

| Source | Function |
| --- | --- |
| Amazon Redshift | `AmazonRedshift.Database(server as text, database as text, optional options as nullable record) as table` |
| Azure Cosmos DB | `CosmosDB.Contents(host as text, optional options as nullable record) as table` |
| Azure Data Explorer (Kusto) | `AzureDataExplorer.Contents(cluster as text, optional database as nullable text, optional tableOrQuery as nullable text, optional options as nullable record) as table` |
| Azure Databricks | `Databricks.Catalogs(host as text, httpPath as text, optional options as nullable record) as table` |
| Dataflows | `PowerPlatform.Dataflows(optional options as nullable record) as table` |
| Dataverse | `CommonDataService.Database(optional server as nullable text, optional options as nullable record) as table` |
| Dynamics 365 Business Central | `Dynamics365BusinessCentral.ApiContentsWithOptions(optional environment as nullable text, optional company as nullable text, optional apiRoute as nullable text, optional options as nullable record) as table` |
| Fabric lakehouse | `Lakehouse.Contents(optional options as nullable record) as table` |
| Fabric warehouse | `Fabric.Warehouse(optional options as nullable record) as table` |
| Google BigQuery | `GoogleBigQuery.Database(optional options as nullable record) as table` |
| Google Sheets | `GoogleSheets.Contents(url as text) as table` |
| MariaDB | `MariaDB.Contents(MariaDB Data Source as text, optional database as nullable text, optional CreateNavigationProperties as nullable logical) as table` |
| Parquet file | `Parquet.Document(binary as binary, optional options as nullable record) as any` |
| Python script | `Python.Execute(script as text, optional arguments as nullable record) as table` |
| R script | `R.Execute(script as text, optional arguments as nullable record) as table` |
| Snowflake | `Snowflake.Databases(server as text, warehouse as text, optional options as nullable record) as table` |

## All

```text
Acterys.Contents() as any
Actian.Contents(server as text, database as text) as any
ADPAnalytics.Contents() as any
AmazonAthena.Databases(DSN as text, optional role as nullable text, optional options as nullable record) as table
AmazonOpenSearchService.Contents(Server as text, Port as number, UseSSL as logical) as table
AmazonRedshift.Database(server as text, database as text, optional options as nullable record) as table
Anaplan.Contents(apiUrl as text, authUrl as text) as table
ApacheHiveLLAP.Database(server as text, database as text, thriftTransport as number, optional options as nullable record) as table
ApacheSpark.Tables(server as text, protocol as number, optional options as nullable record) as table
appFigures.Content(path as text, params as record) as any
appFigures.Tables() as table
AptixInsights.Feed(url as text, optional query as any) as table
Asana.Tables(link as text) as table
AssembleViews.Contents(resourceUrl as text, optional viewAtDate as any) as table
AssembleViews.Feed(resourceUrl as text) as table
AtScale.Cubes(server as text, optional options as nullable record) as table
Attio.Contents(url as text, optional options as nullable record) as table
AutodeskConstructionCloud.Contents(region as text) as table
AutodeskConstructionCloud.Feed(region as text) as table
AutomationAnywhere.Feed(CRVersion as text, CRHostName as text) as table
AutomyDataAnalytics.Contents() as table
AzureCosmosDBForMongoDBvCore.Contents(baseURL as text, optional database as nullable text, optional collection as nullable text) as table
AzureCostManagement.Contents(scope as text, scopeValue as text, numberOfMonths as number, optional parameters as nullable record) as table
AzureCostManagement.Tables(scope as text, scopeValue as text, numberOfMonths as number, optional options as nullable record) as table
AzureDatabaseForMySQL.Database(server as text, database as text) as table
AzureDataExplorer.Contents(cluster as text, optional database as nullable text, optional tableOrQuery as nullable text, optional options as nullable record) as table
AzureDataExplorer.Databases(cluster as text, optional options as nullable record) as list
AzureDataExplorer.KqlDatabase(optional cluster as nullable text, optional database as nullable text, optional tableOrQuery as nullable text, optional options as nullable record) as table
AzureDeviceRegistry.Query(scope as text, optional subscriptions as nullable text, optional namespaces as nullable text, optional customAttributes as nullable text, optional options as nullable record) as table
AzureDevOpsServer.AccountContents(url as text, optional options as nullable record) as table
AzureDevOpsServer.AnalyticsViews(url as text, project as text, optional options as nullable record) as table
AzureDevOpsServer.Feed(url as text, optional options as nullable record) as table
AzureDevOpsServer.Views(url as text, project as text, areaPath as nullable text, optional options as nullable record) as table
AzureEnterprise.Contents(url as text, optional query as nullable record) as binary
AzureEnterprise.Tables(url as text) as table
AzureHiveLLAP.Database(server as text, database as text, optional options as nullable record) as table
AzureHorizonDB.Database(server as text, database as text, optional options as nullable record) as table
AzurePostgreSQL.Database(server as text, database as text, optional options as nullable record) as table
AzureResourceGraph.Query(query as text, optional scope as nullable text, optional subscription as nullable text, optional managementGroup as nullable text, optional options as nullable record) as table
AzureSpark.Tables(server as text, optional options as nullable record) as table
AzureTimeSeriesInsights.Contents(query as record) as table
BI360.Contents(Url as text) as table
BIConnector.Contents(dsnname as text) as table
Bitbucket.Contents(url as text, optional options as nullable record) as table
Bitly.Contents(url as text, optional options as nullable record) as table
BitSightSecurityRatings.Contents(optional company_guid as nullable text, optional affects_rating_findings as nullable logical) as any
Bloomberg.Query(Bloomberg as text) as table
BQECore.Contents() as any
BQL.Query(Bloomberg as text) as table
BuildingConnected.Contents(optional rangeStart as nullable datetimezone, optional rangeEnd as nullable datetimezone, optional includeClosed as nullable logical) as table
CCHTagetik.Contents(URL as text, Database as text, optional AW as nullable text, optional Dataset as nullable text) as table
CCHTagetik.Contents2(URL as text, Database as text, optional AW as nullable text, optional Dataset as nullable text, optional StartDate as nullable datetime, optional EndDate as nullable datetime) as table
CCHTagetik.Contents3(URL as text, Database as text, optional FinancialOptions as nullable record, optional AnalyticalOptions as nullable record, optional AdvancedOptions as nullable record) as table
CCHTagetik.Contents4(URL as text, Database as text, optional options as nullable record) as table
CDataConnectCloud.Contents(optional options as nullable record) as table
CDataConnectCloud.ContentsV2(optional options as nullable record) as table
Cdm.MapToEntity(table as table, columnDefinitions as any, optional defaultType as nullable type, optional defaultCdmClass as nullable text) as table
Cds.Contents(url as text, optional options as nullable record) as any
Cds.Entities(url as text, optional options as nullable record) as table
Celonis.KnowledgeModels(URL as text) as table
Celonis.Navigation(URL as text) as table
Cherwell.SavedSearches(API URL as text, Client ID as text, optional Locale as nullable text, optional Saved Search URL as nullable text) as table
ClickHouse.Database(server as text, port as number, optional database as nullable text, optional options as nullable record) as table
ClickHouseArrowFlight.Database(server as text, port as number, optional database as nullable text, optional options as nullable record) as table
ClickHouseArrowFlight.ValidateConnection(server as text, port as number, optional database as nullable text) as number
CloudBluePSA.Feed(url as text, filter as text) as table
Cognite.Contents(project as text, optional environment as nullable text) as table
CogniteDataSource.Contents(project as text, organization as text) as table
CommonDataService.Database(optional server as nullable text, optional options as nullable record) as table
CosmosDB.Contents(host as text, optional options as nullable record) as table
CustomerInsights.Contents(optional options as nullable record) as table
Databricks.Catalogs(host as text, httpPath as text, optional options as nullable record) as table
Databricks.Contents(host as text, httpPath as text, optional options as nullable record) as table
Databricks.Query(host as text, httpPath as text, optional options as nullable record) as function
DatabricksMultiCloud.Catalogs(host as text, httpPath as text, optional options as nullable record) as table
DatabricksMultiCloud.Query(host as text, httpPath as text, optional options as nullable record) as function
DataLake.Contents(url as text, optional options as nullable record) as table
DataLake.Files(url as text, optional options as nullable record) as table
DataVirtuality.Database(server as text, database as text, optional options as nullable record) as table
DataWorld.Contents() as table
DataWorld.Dataset(owner as text, id as text, optional query as nullable text) as table
DCWInsights.Feed(url as text, optional query as any) as table
DeltaSharing.Contents(host as text, optional options as nullable record) as table
Denodo.Contents(DSN as text, optional debug as nullable logical, optional options as nullable record) as table
DocumentDB.Contents(url as text, optional database as nullable text, optional collection as nullable text, optional options as nullable record) as table
Dremio.Databases(server as text, optional engine as nullable text, optional routingTag as nullable text, optional routingQueue as nullable text) as table
Dremio.DatabasesV300(server as text, encryption as text, optional engine as nullable text, optional routingTag as nullable text, optional routingQueue as nullable text) as table
Dremio.DatabasesV370(server as text, encryption as text, optional engine as nullable text, optional routingTag as nullable text, optional routingQueue as nullable text, optional options as nullable record) as table
DremioCloud.Databases(projectId as text, optional engine as nullable text) as table
DremioCloud.DatabasesByServer(server as text, optional projectId as nullable text, optional engine as nullable text) as table
DremioCloud.DatabasesByServerV330(server as text, optional projectId as nullable text, optional engine as nullable text, optional routingTag as nullable text, optional routingQueue as nullable text) as table
DremioCloud.DatabasesByServerV360(server as text, optional projectId as nullable text, optional engine as nullable text, optional routingTag as nullable text, optional routingQueue as nullable text, optional encryption as nullable text) as table
DremioCloud.DatabasesByServerV370(server as text, optional projectId as nullable text, optional engine as nullable text, optional routingTag as nullable text, optional routingQueue as nullable text, optional encryption as nullable text, optional options as nullable record) as table
DremioTesting.Contents() as any
Dynamics365BusinessCentral.ApiContents(optional environment as nullable text, optional company as nullable text, optional apiRoute as nullable text) as table
Dynamics365BusinessCentral.ApiContentsWithOptions(optional environment as nullable text, optional company as nullable text, optional apiRoute as nullable text, optional options as nullable record) as table
Dynamics365BusinessCentral.Contents(optional company as nullable text) as table
Dynamics365BusinessCentral.EnvironmentContents(optional environment as nullable text, optional company as nullable text) as table
Dynamics365BusinessCentralOnPremises.Contents(url as text, optional company as nullable text) as table
DynamicsNav.Contents(url as text, optional company as nullable text) as table
DynatraceGrail.Contents(url as text, optional QueryInput as nullable text, optional options as nullable record) as table
EduFrame.Contents(domainSlug as text) as table
Emigo.Contents(optional DataRestrictionType as nullable text, optional DataRestrictionValue as nullable text, optional DataRestrictionMode as nullable text, optional AuthorizationMode as nullable text) as table
Emigo.GetExtractFunction(ExtractName as text, optional DataRestrictionType as nullable text, optional DataRestrictionValue as nullable text, optional DataRestrictionMode as nullable text) as any
EmigoDataSourceConnector.GetExtractFunction(ExtractName as text, optional DataRestrictionType as nullable text, optional DataRestrictionValue as nullable text, optional DataRestrictionMode as nullable text) as any
EntersoftBusinessSuite.Contents() as any
EQuIS.Contents(baseUri as text) as table
eWayCRM.Contents(optional IncludeRelations as nullable logical) as table
eWayCRM.Contents2(optional options as nullable record) as table
ExactOnlinePremium.Contents() as table
Exasol.Database(server as text, encrypted as text) as table
Fabric.Warehouse(optional options as nullable record) as table
FabricSql.Contents(optional options as nullable record) as table
FactSetAnalytics.ConnectionCheck() as any
FactSetAnalytics.Contents() as table
FactSetAnalytics.Functions() as table
FactSetRMS.Functions(optional options as nullable record) as table
Fhir.Contents(url as text, optional searchQuery as nullable text) as table
FifteenFive.Contents(url as text, optional options as nullable record) as table
Foundry.Contents(BaseUri as text, optional datasetRid as nullable text, optional branch as nullable text) as table
Funnel.Contents() as table
Github.Contents(url as text) as any
Github.PagedTable(url as text) as any
Github.Tables(RepositoryOwner as text, Repository as text) as table
GoogleBigQuery.Database(optional options as nullable record) as table
GoogleBigQueryAad.Database(billingProject as text, optional options as nullable record) as table
GoogleSheets.Contents(url as text) as table
HexagonSmartApi.ApplySelectList(serviceRoot as text, inputSelectListTarget as any) as table
HexagonSmartApi.ApplyUnitsOfMeasure(serviceRoot as text, unitsOfMeasureTarget as any, unitCategory as text, fromUnit as text, toUnit as text, precision as number) as any
HexagonSmartApi.ExecuteParametricFilterOnFilterRecord(url as text, filter as record, optional objectHierarchyName as nullable text, optional objectHierarchyResourceIds as nullable text, optional objectTypes as nullable text, optional queryExpression as nullable text) as any
HexagonSmartApi.ExecuteParametricFilterOnFilterUrl(url as text, filterTarget as text, parameterNames as record, optional objectHierarchyNameInput as nullable text, optional objectHierarchyResourceIdsInput as nullable text, optional objectTypesInput as nullable text, optional queryExpressionInput as nullable text) as any
HexagonSmartApi.Feed(url as text, optional headers as nullable text, optional odataFeedVersion as nullable text) as table
HexagonSmartApi.GenerateParametricFilterByFilterSourceType(serviceRoot as text, inputFilterSource as any) as any
HexagonSmartApi.GetODataMetadata(url as text, optional includeAnnotations as nullable logical) as any
HexagonSmartApi.Typecast(typecastTarget as any, outputType as text) as function
Impala.Database(server as text, optional options as nullable record) as table
Indexima.Database(server as text, port as number, optional ODBCdriver as nullable text, optional options as nullable record) as table
IndustrialAppStore.NavigationTable() as any
InformationGrid.Contents(server as text) as table
IntersystemsHealthInsight.Database(host as text, port as number, namespace as text, ssl as text, hideSystemTables as text) as table
Intune.Contents(maxHistoryDays as number) as table
IntuneV2.Contents(dataWarehouseAsuUri as text, optional options as nullable record) as table
inwink.ScopeContents(customerId as text, scope as text, scopeId as text) as table
IRIS.Database(host as text, port as number, namespace as text, optional ssl as nullable text, optional logs as nullable text) as table
JamfPro.Contents(jamfUrl as text) as text
JethroODBC.Database(server as text, database as text, optional options as nullable record) as table
Kognitwin.Contents(url as text) as table
Kusto.Contents(cluster as text, optional database as nullable text, optional tableOrQuery as nullable text, optional options as nullable record) as table
Kusto.Databases(cluster as text, optional options as nullable record) as list
kxkdbinsightsenterprise.Contents(HostUrl as text) as table
Kyligence.Database(Server as text, Port as text, Project as text, optional options as nullable record) as table
KyvosODBC.Databases(server as text, httpPath as text, encryption as text) as table
Lakehouse.Contents(optional options as nullable record) as table
LEAP.Contents() as table
Linkar.Contents(server as text, entrypoint as text, port as number, optional language as nullable text, optional freetext as nullable text, optional customvars as nullable text, optional FileName as nullable text, optional SelectClause as nullable text, optional DictClause as nullable text, optional SortClause as nullable text, optional sqlmode as nullable logical) as table
LinkedIn.SalesContracts() as table
LinkedIn.SalesContractsWithReportAccess() as table
LinkedIn.SalesNavigator(selectContracts as text, optional startAt as nullable date, optional endAt as nullable date) as table
LinkedIn.SalesNavigatorAnalytics(contractName as text, action as text, startAt as date, endAt as date) as table
LinkedIn.SalesNavigatorAnalyticsImpl(contractName as text, action as text, startAt as date, endAt as date) as any
LinkedInLearning.Contents(optional start_date as nullable datetime, optional end_date as nullable datetime) as any
MailChimp.Collection(path as text, optional entityName as nullable text) as table
MailChimp.Instance(path as text) as table
MailChimp.Tables() as table
MailChimp.TablesV2() as table
MariaDB.Contents(MariaDB Data Source as text, optional database as nullable text, optional CreateNavigationProperties as nullable logical) as table
Marketo.Activities(url as text, startTime as date, activityIds as list) as table
Marketo.Leads(url as text, leadIds as list, optional options as any) as table
Marketo.Tables(url as text, QueryStart as date) as table
MarkLogicODBC.Contents(server as text, port as number) as table
MicrosoftAzureDataManagerForEnergy.Search(serviceName as text, dataPartition as text, kind as text, query as text, optional limit as nullable number, optional returnedFields as nullable text) as table
MicrosoftGraphSecurity.Contents(version as text, optional options as nullable record) as table
MicrosoftSentinel.Contents(cluster as text, optional database as nullable text, optional tableOrQuery as nullable text, optional options as nullable record) as table
MicroStrategyDataset.Contents(libraryUrl as text, optional authMode as nullable text, optional options as nullable record) as table
MicroStrategyDataset.TestConnection(libraryUrl as text) as any
Mixpanel.Contents(url as text) as any
Mixpanel.Export(fromDate as text, toDate as text, optional events as nullable list, optional bucket as nullable text) as any
Mixpanel.FunnelById(funnelId as number, optional fromDate as nullable text, optional toDate as nullable text, optional length as nullable number, optional interval as nullable number) as any
Mixpanel.FunnelByName(funnelName as text, optional fromDate as nullable text, optional toDate as nullable text, optional length as nullable number, optional interval as nullable number) as any
Mixpanel.Funnels() as any
Mixpanel.Segmentation(event as text, fromDate as text, toDate as text, optional whereClause as nullable text, optional unit as nullable text, optional interval as nullable number, optional countType as nullable text, optional onProperty as nullable text, optional limit as nullable number, optional where as nullable text) as any
Mixpanel.Tables() as any
MongoDBAtlasODBC.Contents(mongodbUri as text, database as text, optional options as nullable record) as table
MongoDBAtlasODBC.Query(mongoDbUri as any, database as any, query as any, optional options as any) as any
Netezza.Database(server as text, database as text, optional options as nullable record) as table
OneLake.Contents(path as text, optional options as nullable record) as table
OneLake.SqlAnalytics(workspace as text, database as text, artifactType as text, optional options as nullable record) as table
OneStream.Navigation(OneStreamURL as text) as any
OpenSearchProject.Contents(Server as text, Port as number, UseSSL as logical) as table
Parquet.Document(binary as binary, optional options as nullable record) as any
Parquet.Metadata(binary as binary) as any
Paxata.Contents(url as text) as table
PlanviewEnterprise.CallQueryService(url as text, database as text, sqlQueryString as text) as table
PlanviewEnterprise.Feed(url as text, database as text) as table
PlanviewOKR.Contents(ODataURL as text) as table
PlanviewProjectplace.Contents(ODataURL as text) as table
PowerBI.Dataflows(optional options as nullable record) as table
PowerBI.Datamarts(optional server as nullable text) as table
PowerPlatform.Dataflows(optional options as nullable record) as table
ProductInsights.Contents() as table
ProductInsights.QueryMetric(urlAndQuery as text) as any
Profisee.Tables(url as text) as table
Projectplace.Feed(ODataURL as text) as table
Python.Execute(script as text, optional arguments as nullable record) as table
QubolePresto.Contents(dsn as text) as any
QuickBase.Contents(url as text) as table
QuickBooks.Query(query as text, optional schema as nullable type) as table
QuickBooks.Report(urlFragment as text) as table
QuickBooks.Tables() as any
R.Execute(script as text, optional arguments as nullable record) as table
Resource.Access(resource as any, optional nativeQuery as nullable text, optional options as nullable record) as any
Roamler.Contents() as any
Samsara.Records(Region as text, RangeStart as text, optional RangeEnd as nullable text) as table
SDMX.Contents(url as text, Option as text, optional Language as nullable text) as table
ShortcutsBI.Contents() as table
SingleStoreODBC.Contents(ServerAddr as text, Database as text, optional options as nullable record) as table
SingleStoreODBC.Database(ServerAddr as text, Database as text, optional UseSSL as nullable logical) as table
SingleStoreODBC.DataSource(ServerAddr as text, Database as text, optional UseSSL as nullable logical) as table
SingleStoreODBC.Query(ServerAddr as text, Database as text, optional Query as nullable text) as table
Siteimprove.Contents() as table
Smartsheet.Content(endpoint as text) as any
Smartsheet.Query(endpoint as text, args as text, headers as record) as any
Smartsheet.Tables() as table
SmartsheetGlobal.Contents(region as text, optional options as nullable record) as table
SmartsheetGlobal.Query(region as text, endpoint as text, args as text, headers as record, optional options as nullable record) as any
Snowflake.Databases(server as text, warehouse as text, optional options as nullable record) as table
SoftOneBI.Contents() as table
SolarWindsServiceDesk.Contents() as any
SolarWindsServiceDesk.ContentsV110(optional RangeStart as nullable datetime, optional RangeEnd as nullable datetime) as any
SolarWindsServiceDesk.ContentsV113(optional RangeStart as nullable datetime, optional RangeEnd as nullable datetime, optional CustomFieldsStr as nullable text) as any
Spark.Tables(server as text, protocol as number, optional options as nullable record) as table
SparkPost.GetList(Path as text) as table
SparkPost.GetTable(DaysToAggregate as number, MetricColumns as text, NonMetricColumns as text, Path as text) as table
SparkPost.NavTable(DaysToAggregate as number) as table
Spigit.Contents(ODataURL as text) as table
StarburstAad.Contents(Host as text, Port as number, optional options as nullable record) as table
StarburstPresto.Contents(Host as text, Port as number, optional options as nullable record) as table
Stripe.Contents(method as text, optional query as nullable record, optional pageLimit as nullable number) as table
Stripe.Method(method as text, additionalParameters as record, ColumnNames as list) as table
Stripe.Tables() as table
SumTotal.ODataFeed(url as text) as table
Supermetrics.Render() as table
Supermetrics.Test() as any
SurveyMonkey.Contents() as table
SweetIQ.Contents(optional clientId as nullable text, optional path as nullable text, optional optionalParameter as nullable text) as any
SweetIQ.Tables() as any
Synapse.Contents(optional option as nullable record) as table
TeamDesk.Database(url as text) as table
TeamDesk.Select(url as text, optional table as nullable text, optional columns as any, optional filter as nullable text, optional orderBy as any) as table
TeamDesk.SelectView(url as text, optional table as nullable text, optional view as nullable text, optional filter as nullable text) as table
TeamsAnalytics.Contents() as table
Tenforce.Contents(ApplicationUrl as text, ListId as text, DataType as text) as table
TibcoTdv.DataSource(dsn as text, optional advancedOptions as nullable text, optional options as nullable record) as table
TimeSeriesInsights.Contents(query as record) as table
Troux.CustomFeed(url as text, query as text) as table
Troux.Feed(url as text) as table
Troux.TestConnection(url as text) as any
Twilio.Contents(URL as any, collectionName as any, optional historyInMonths as any, optional dateLabel as any) as any
Twilio.Tables(historyMonths as number) as table
Twilio.URL(url as any) as any
Usercube.Universes(serverUrl as text) as table
Value.ResourceExpression(value as any) as any
Vena.Contents(source as text, optional modelQuery as nullable text, optional apiVersion as nullable text) as table
Vertica.Database(server as text, database as text, optional options as nullable record) as table
VesselInsight.Contents() as any
VivaInsights.Data(scopeId as text, optional jobName as nullable text, optional jobId as nullable text, optional options as nullable record) as table
VivaInsightsApi.GetResults(optional options as nullable record, optional env as nullable text) as any
VSTS.AccountContents(url as text, optional options as nullable record) as binary
VSTS.AnalyticsViews(url as text, project as text, optional options as nullable record) as table
VSTS.Contents(url as text, optional options as nullable record) as binary
VSTS.Feed(url as text, optional options as nullable record) as table
VSTS.Views(url as text, project as text, areaPath as nullable text, optional options as nullable record) as table
Webtrends.KeyMetrics(ProfileId as text, optional startDate as nullable date, optional endDate as nullable date) as table
Webtrends.Profile() as any
Webtrends.ReportContents(ProfileId as text, ReportId as text, optional startDate as nullable date, optional endDate as nullable date) as table
Webtrends.Tables(ProfileId as text, optional startDate as nullable date, optional endDate as nullable date) as table
WebtrendsAnalytics.Tables(ProfileId as text, Period as text, reportType as text, optional startDate as nullable date, optional endDate as nullable date, optional startPeriod as nullable text, optional endPeriod as nullable text) as table
Windsor.Main() as table
Witivio.Contents(botId as text) as table
WorkforceDimensions.Contents(configurationServer as text, workForceDimensionsServer as text, symbolicPeriod as text, optional startDate as nullable date, optional endDate as nullable date) as text
Wrike.Contents() as table
Zendesk.Collection(url as any, collectionName as any, optional schema as any) as any
Zendesk.Tables(url as text) as table
ZendeskData.Contents(url as text, optional options as nullable record) as table
ZohoCreator.Contents(creatordomain as text, scopname as text, applinkname as text, reportlinkname as text) as any
Zucchetti.Contents(Url as text, Environment as text) as table
```
