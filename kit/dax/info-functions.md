# DAX: INFO functions

Each returns a table describing the model. Use them in a query, such as `EVALUATE INFO.VIEW.MEASURES()`. The `INFO.VIEW` ones are easiest to read, and are the only ones that also work in calculated tables.

Other INFO functions take optional pairs to narrow the result: `INFO.TABLES("Name", "Sales")`.

### INFO.VIEW.COLUMNS

Columns: ID, Name, Table, DataType, DataCategory, Description, IsHidden, IsUnique, IsKey, IsNullable, Alignment, SummarizeBy, ColumnStorage, Type, SourceColumn, Expression, FormatString, IsAvailableInMDX, SortByColumn, GroupingBehavior, SourceProviderType, DisplayFolder, AlternateOf, LineageTag, StringIndexingBehavior, FullTextIndexingBehavior, ExtendedProperties, GroupByColumns. [Page](https://learn.microsoft.com/en-us/dax/info-view-columns-function-dax)

### INFO.VIEW.MEASURES

Columns: ID, Name, Table, Description, DataType, Expression, FormatString, IsHidden, State, KPIID, IsSimpleMeasure, DisplayFolder, DetailRowsDefinition, DataCategory, FormatStringDefinition, LineageTag, ExtendedProperties. [Page](https://learn.microsoft.com/en-us/dax/info-view-measures-function-dax)

### INFO.VIEW.RELATIONSHIPS

Columns: ID, Name, Relationship, Model, IsActive, CrossFilteringBehavior, RelyOnReferentialIntegrity, FromTable, FromColumn, FromCardinality, ToTable, ToColumn, ToCardinality, State, SecurityFilteringBehavior, ExtendedProperties. [Page](https://learn.microsoft.com/en-us/dax/info-view-relationships-function-dax)

### INFO.VIEW.TABLES

Columns: ID, Name, Model, DataCategory, Description, IsHidden, StorageMode, TableStorage, Expression, ShowAsVariationOnly, IsPrivate, CalculationGroupPrecedence, LineageTag, ExtendedProperties. [Page](https://learn.microsoft.com/en-us/dax/info-view-tables-function-dax)

### INFO.ALTERNATEOFDEFINITIONS

Columns: ID, ColumnID, BaseColumnID, BaseTableID, Summarization. [Page](https://learn.microsoft.com/en-us/dax/info-alternateofdefinitions-function-dax)

### INFO.ANNOTATIONS

Columns: ID, ObjectID, ObjectType, Name, Value, ModifiedTime. [Page](https://learn.microsoft.com/en-us/dax/info-annotations-function-dax)

### INFO.ATTRIBUTEHIERARCHIES

Columns: ID, ColumnID, State, AttributeHierarchyStorageID, ModifiedTime, RefreshedTime. [Page](https://learn.microsoft.com/en-us/dax/info-attributehierarchies-function-dax)

### INFO.ATTRIBUTEHIERARCHYSTORAGES

Columns: ID, AttributeHierarchyID, SortOrder, OptimizationLevel, MaterializationType, ColumnPositionToData, ColumnDataToPosition, DistinctDataCount, DataVersion, StorageFileID, SystemTableID, HasStatistics, MinValue, MaxValue, StringValueMaxLength. [Page](https://learn.microsoft.com/en-us/dax/info-attributehierarchystorages-function-dax)

### INFO.CALCDEPENDENCY

Columns: DATABASE\_NAME, OBJECT\_TYPE, TABLE, OBJECT, EXPRESSION, REFERENCED\_OBJECT\_TYPE, REFERENCED\_TABLE, REFERENCED\_OBJECT, REFERENCED\_EXPRESSION, QUERY. [Page](https://learn.microsoft.com/en-us/dax/info-calcdependency-function-dax)

### INFO.CALCULATIONGROUPS

Columns: ID, TableID, Description, ModifiedTime, Precedence. [Page](https://learn.microsoft.com/en-us/dax/info-calculationgroups-function-dax)

### INFO.CALCULATIONITEMS

Columns: ID, CalculationGroupID, FormatStringDefinition, Name, Description, ModifiedTime, State, ErrorMessage, Expression, Ordinal. [Page](https://learn.microsoft.com/en-us/dax/info-calculationitems-function-dax)

### INFO.CALENDARCOLUMNGROUPS

Columns: ID, CalendarID, TimeUnit, ModifiedTime. [Page](https://learn.microsoft.com/en-us/dax/info-calendarcolumngroups-function-dax)

### INFO.CALENDARCOLUMNREFERENCES

Columns: ID, CalendarColumnGroupID, IsPrimaryColumn, ModifiedTime. [Page](https://learn.microsoft.com/en-us/dax/info-calendarcolumnreferences-function-dax)

### INFO.CALENDARS

Columns: ID, TableID, Name, Description, LineageTag, SourceLineageTag, ModifiedTime. [Page](https://learn.microsoft.com/en-us/dax/info-calendars-function-dax)

### INFO.CATALOGS

Columns: CATALOG\_NAME, DESCRIPTION, ROLES, DATE\_MODIFIED, COMPATIBILITY\_LEVEL, TYPE, VERSION, DATABASE\_ID, DATABASE\_GUID, DATE\_QUERIED, CURRENTLY\_USED, POPULARITY, WEIGHTEDPOPULARITY, CLIENTCACHEREFRESHPOLICY, ENCRYPTION\_LEVEL, CRYPTOKEY\_UPDATED. [Page](https://learn.microsoft.com/en-us/dax/info-catalogs-function-dax)

### INFO.CHANGEDPROPERTIES

Columns: ID, ObjectID, ObjectType, Property. [Page](https://learn.microsoft.com/en-us/dax/info-changedproperties-function-dax)

### INFO.COLUMNPARTITIONSTORAGES

Columns: ID, ColumnStorageID, PartitionStorageID, DataVersion, State, SegmentStorageID, StorageFileID. [Page](https://learn.microsoft.com/en-us/dax/info-columnpartitionstorages-function-dax)

### INFO.COLUMNPERMISSIONS

Columns: ID, TablePermissionID, ColumnID, ModifiedTime, MetadataPermission. [Page](https://learn.microsoft.com/en-us/dax/info-columnpermissions-function-dax)

### INFO.COLUMNS

Columns: ID, TableID, ExplicitName, InferredName, ExplicitDataType, InferredDataType, DataCategory, Description, IsHidden, State, IsUnique, IsKey, IsNullable, Alignment, TableDetailPosition, IsDefaultLabel, IsDefaultImage, SummarizeBy, ColumnStorageID, Type, SourceColumn, ColumnOriginID, Expression, FormatString, IsAvailableInMDX, SortByColumnID, AttributeHierarchyID, ModifiedTime, StructureModifiedTime, RefreshedTime, SystemFlags, KeepUniqueRows, DisplayOrdinal, ErrorMessage, SourceProviderType, DisplayFolder, EncodingHint, RelatedColumnDetailsID, AlternateOfID, LineageTag, SourceLineageTag. [Page](https://learn.microsoft.com/en-us/dax/info-columns-function-dax)

### INFO.COLUMNSTORAGES

Columns: ID, ColumnID, Name, StoragePosition, DictionaryStorageID, Settings, ColumnFlags, Collation, OrderByColumn, Locale, BinaryCharacters, Statistics\_DistinctStates, Statistics\_MinDataID, Statistics\_MaxDataID, Statistics\_OriginalMinSegmentDataID, Statistics\_RLESortOrder, Statistics\_RowCount, Statistics\_HasNulls, Statistics\_RLERuns, Statistics\_OthersRLERuns, Statistics\_Usage, Statistics\_DBType, Statistics\_XMType. [Page](https://learn.microsoft.com/en-us/dax/info-columnstorages-function-dax)

### INFO.CSDLMETADATA

Columns: METADATA. [Page](https://learn.microsoft.com/en-us/dax/info-csdlmetadata-function-dax)

### INFO.CULTURES

Columns: ID, ModelID, Name, LinguisticMetadataID, ModifiedTime, StructureModifiedTime. [Page](https://learn.microsoft.com/en-us/dax/info-cultures-function-dax)

### INFO.DATACOVERAGEDEFINITIONS

Columns: ID, PartitionID, Description, Expression, ModifiedTime, State, ErrorMessage. [Page](https://learn.microsoft.com/en-us/dax/info-datacoveragedefinitions-function-dax)

### INFO.DATASOURCES

Columns: ID, ModelID, Name, Description, Type, ConnectionString, ImpersonationMode, Account, Password, MaxConnections, Isolation, Timeout, Provider, ModifiedTime, ConnectionDetails, Options, Credential, ContextExpression. [Page](https://learn.microsoft.com/en-us/dax/info-datasources-function-dax)

### INFO.DELTATABLEMETADATASTORAGES

Columns: ID, PartitionStorageID, DataSourceReference, TableName, RootLocation, CurrentVersion, TableObjectID, DatamartObjectID, FramedSchemaName, FallbackReason, DeltaColumnMappingMode, DeltaLogETag, ArtifactObjectId, ArtifactSecurityVersion. [Page](https://learn.microsoft.com/en-us/dax/info-deltatablemetadatastorages-function-dax)

### INFO.DEPENDENCIES

Columns: DATABASE\_NAME, OBJECT\_TYPE, TABLE, OBJECT, EXPRESSION, REFERENCED\_OBJECT\_TYPE, REFERENCED\_TABLE, REFERENCED\_OBJECT, REFERENCED\_EXPRESSION, QUERY. [Page](https://learn.microsoft.com/en-us/dax/info-dependencies-function-dax)

### INFO.DETAILROWSDEFINITIONS

Columns: ID, ObjectID, ObjectType, Expression, ModifiedTime, State, ErrorMessage. [Page](https://learn.microsoft.com/en-us/dax/info-detailrowsdefinitions-function-dax)

### INFO.DICTIONARYSTORAGES

Columns: ID, ColumnStorageID, Type, DataType, DataVersion, BaseId, Magnitude, LastId, IsNullable, IsUnique, IsOperatingOn32, DictionaryFlags, StorageFileID, Size. [Page](https://learn.microsoft.com/en-us/dax/info-dictionarystorages-function-dax)

### INFO.EXCLUDEDARTIFACTS

Columns: not listed on the page. [Page](https://learn.microsoft.com/en-us/dax/info-excludedartifacts-function-dax)

### INFO.EXPRESSIONS

Columns: ID, ModelID, Name, Description, Kind, Expression, ModifiedTime, QueryGroupID, ParameterValuesColumnID, MAttributes, LineageTag, SourceLineageTag. [Page](https://learn.microsoft.com/en-us/dax/info-expressions-function-dax)

### INFO.EXTENDEDPROPERTIES

Columns: ID, ObjectID, ObjectType, Name, Type, Value, ModifiedTime. [Page](https://learn.microsoft.com/en-us/dax/info-extendedproperties-function-dax)

### INFO.FORMATSTRINGDEFINITIONS

Columns: ID, ObjectID, ObjectType, Expression, ModifiedTime, State, ErrorMessage. [Page](https://learn.microsoft.com/en-us/dax/info-formatstringdefinitions-function-dax)

### INFO.FUNCTIONS

Columns: FUNCTION\_NAME, DESCRIPTION, PARAMETER\_LIST, RETURN\_TYPE, ORIGIN, INTERFACE\_NAME, LIBRARY\_NAME, DLL\_NAME, HELP\_FILE, HELP\_CONTEXT, OBJECT, CAPTION, PARAMETERINFO, DIRECTQUERY\_PUSHABLE, VISUAL\_CALCULATIONS\_INFO. [Page](https://learn.microsoft.com/en-us/dax/info-functions-function-dax)

### INFO.GENERALSEGMENTMAPSEGMENTMETADATASTORAGES

Columns: ID, SegmentMapStorageID, RecordCount, Ordinal. [Page](https://learn.microsoft.com/en-us/dax/info-generalsegmentmapsegmentmetadatastorages-function-dax)

### INFO.GROUPBYCOLUMNS

Columns: ID, RelatedColumnDetailsID, GroupingColumnID, ModifiedTime. [Page](https://learn.microsoft.com/en-us/dax/info-groupbycolumns-function-dax)

### INFO.HIERARCHIES

Columns: ID, TableID, Name, Description, IsHidden, State, HierarchyStorageID, ModifiedTime, StructureModifiedTime, RefreshedTime, DisplayFolder, HideMembers, LineageTag, SourceLineageTag. [Page](https://learn.microsoft.com/en-us/dax/info-hierarchies-function-dax)

### INFO.HIERARCHYSTORAGES

Columns: ID, HierarchyID, Name, LevelDefinition, MaterializationType, StructureType, SystemTableID. [Page](https://learn.microsoft.com/en-us/dax/info-hierarchystorages-function-dax)

### INFO.KPIS

Columns: ID, MeasureID, Description, TargetDescription, TargetExpression, TargetFormatString, StatusGraphic, StatusDescription, StatusExpression, TrendGraphic, TrendDescription, TrendExpression, ModifiedTime. [Page](https://learn.microsoft.com/en-us/dax/info-kpis-function-dax)

### INFO.LEVELS

Columns: ID, HierarchyID, Ordinal, Name, Description, ColumnID, ModifiedTime, LineageTag, SourceLineageTag. [Page](https://learn.microsoft.com/en-us/dax/info-levels-function-dax)

### INFO.LINGUISTICMETADATA

Columns: ID, CultureID, Content, ModifiedTime, ContentType. [Page](https://learn.microsoft.com/en-us/dax/info-linguisticmetadata-function-dax)

### INFO.MEASURES

Columns: ID, TableID, Name, Description, DataType, Expression, FormatString, IsHidden, State, ModifiedTime, StructureModifiedTime, KPIID, IsSimpleMeasure, ErrorMessage, DisplayFolder, DetailRowsDefinitionID, DataCategory, LineageTag, SourceLineageTag. [Page](https://learn.microsoft.com/en-us/dax/info-measures-function-dax)

### INFO.MODEL

Columns: ID, Name, Description, StorageLocation, DefaultMode, DefaultDataView, Culture, Collation, ModifiedTime, StructureModifiedTime, Version, DataAccessOptions, DefaultMeasureID, DefaultPowerBIDataSourceVersion, ForceUniqueNames, DiscourageImplicitMeasures, DataSourceVariablesOverrideBehavior, DataSourceDefaultMaxConnections, SourceQueryCulture, MAttributes, DiscourageCompositeModels, AutomaticAggregationOptions, DisableAutoExists, VersionMarker. [Page](https://learn.microsoft.com/en-us/dax/info-model-function-dax)

### INFO.OBJECTTRANSLATIONS

Columns: ID, CultureID, ObjectID, ObjectType, Property, Value, ModifiedTime. [Page](https://learn.microsoft.com/en-us/dax/info-objecttranslations-function-dax)

### INFO.PARQUETFILESTORAGES

Columns: ID, DeltaTableMetadataStorageID, Size, Location, CreatedVersion, DeletedVersion, RowgroupCount, Ordinal, ETag, DeletionVectorFileLocation, DeletionVectorBitmapOffset, DeletionVectorBitmapSize, DeletionVectorFileETag. [Page](https://learn.microsoft.com/en-us/dax/info-parquetfilestorages-function-dax)

### INFO.PARTITIONS

Columns: ID, TableID, Name, Description, DataSourceID, QueryDefinition, State, Type, PartitionStorageID, Mode, DataView, ModifiedTime, RefreshedTime, SystemFlags, ErrorMessage, RetainDataTillForceCalculate, RangeStart, RangeEnd, RangeGranularity, RefreshBookmark, QueryGroupID, ExpressionSourceID, MAttributes. [Page](https://learn.microsoft.com/en-us/dax/info-partitions-function-dax)

### INFO.PARTITIONSTORAGES

Columns: ID, PartitionID, Name, StoragePosition, SegmentMapStorageID, DataObjectId, StorageFolderID, DeltaTableMetadataStorageID. [Page](https://learn.microsoft.com/en-us/dax/info-partitionstorages-function-dax)

### INFO.PERSPECTIVECOLUMNS

Columns: ID, PerspectiveTableID, ColumnID, ModifiedTime. [Page](https://learn.microsoft.com/en-us/dax/info-perspectivecolumns-function-dax)

### INFO.PERSPECTIVEHIERARCHIES

Columns: ID, PerspectiveTableID, HierarchyID, ModifiedTime. [Page](https://learn.microsoft.com/en-us/dax/info-perspectivehierarchies-function-dax)

### INFO.PERSPECTIVEMEASURES

Columns: ID, PerspectiveTableID, MeasureID, ModifiedTime. [Page](https://learn.microsoft.com/en-us/dax/info-perspectivemeasures-function-dax)

### INFO.PERSPECTIVES

Columns: ID, ModelID, Name, Description, ModifiedTime. [Page](https://learn.microsoft.com/en-us/dax/info-perspectives-function-dax)

### INFO.PERSPECTIVETABLES

Columns: ID, PerspectiveID, TableID, IncludeAll, ModifiedTime. [Page](https://learn.microsoft.com/en-us/dax/info-perspectivetables-function-dax)

### INFO.PROPERTIES

Columns: PropertyName, PropertyDescription, PropertyType, PropertyAccessType, IsRequired, Value. [Page](https://learn.microsoft.com/en-us/dax/info-properties-function-dax)

### INFO.QUERYGROUPS

Columns: ID, ModelID, Folder, Description. [Page](https://learn.microsoft.com/en-us/dax/info-querygroups-function-dax)

### INFO.REFRESHPOLICIES

Columns: ID, TableID, PolicyType, RollingWindowGranularity, RollingWindowPeriods, IncrementalGranularity, IncrementalPeriods, IncrementalPeriodsOffset, PollingExpression, SourceExpression, Mode. [Page](https://learn.microsoft.com/en-us/dax/info-refreshpolicies-function-dax)

### INFO.RELATEDCOLUMNDETAILS

Columns: ID, ModifiedTime. [Page](https://learn.microsoft.com/en-us/dax/info-relatedcolumndetails-function-dax)

### INFO.RELATIONSHIPINDEXSTORAGES

Columns: ID, RelationshipStorageID, IndexType, Flags, RecordCount, SecondaryRecordCount, StorageFolderID, StorageFileID, SystemTableID, SecondarySystemTableID. [Page](https://learn.microsoft.com/en-us/dax/info-relationshipindexstorages-function-dax)

### INFO.RELATIONSHIPS

Columns: ID, ModelID, Name, IsActive, Type, CrossFilteringBehavior, JoinOnDateBehavior, RelyOnReferentialIntegrity, FromTableID, FromColumnID, FromCardinality, ToTableID, ToColumnID, ToCardinality, State, RelationshipStorageID, RelationshipStorage2ID, ModifiedTime, RefreshedTime, SecurityFilteringBehavior. [Page](https://learn.microsoft.com/en-us/dax/info-relationships-function-dax)

### INFO.RELATIONSHIPSTORAGES

Columns: ID, RelationshipID, Name, DefinitionType, Cardinality, Flags, RelationshipIndexStorageID. [Page](https://learn.microsoft.com/en-us/dax/info-relationshipstorages-function-dax)

### INFO.ROLEMEMBERSHIPS

Columns: ID, RoleID, MemberName, MemberID, IdentityProvider, MemberType, ModifiedTime. [Page](https://learn.microsoft.com/en-us/dax/info-rolememberships-function-dax)

### INFO.ROLES

Columns: ID, ModelID, Name, Description, ModelPermission, ModifiedTime. [Page](https://learn.microsoft.com/en-us/dax/info-roles-function-dax)

### INFO.SEGMENTMAPSTORAGES

Columns: ID, PartitionStorageID, Type, RecordCount, SegmentCount, RecordsPerSegment. [Page](https://learn.microsoft.com/en-us/dax/info-segmentmapstorages-function-dax)

### INFO.SEGMENTSTORAGES

Columns: ID, SegmentCount, StorageFileID. [Page](https://learn.microsoft.com/en-us/dax/info-segmentstorages-function-dax)

### INFO.STORAGEFILES

Columns: ID, OwnerID, OwnerType, StorageFolderID, FileName. [Page](https://learn.microsoft.com/en-us/dax/info-storagefiles-function-dax)

### INFO.STORAGEFOLDERS

Columns: ID, OwnerID, OwnerType, Path. [Page](https://learn.microsoft.com/en-us/dax/info-storagefolders-function-dax)

### INFO.STORAGETABLECOLUMNS

Columns: DATABASE\_NAME, CUBE\_NAME, MEASURE\_GROUP\_NAME, DIMENSION\_NAME, ATTRIBUTE\_NAME, TABLE\_ID, COLUMN\_ID, COLUMN\_TYPE, COLUMN\_ENCODING, DATATYPE, ISKEY, ISUNIQUE, ISNULLABLE, ISROWNUMBER, DICTIONARY\_SIZE, DICTIONARY\_ISPAGEABLE, DICTIONARY\_ISRESIDENT, DICTIONARY\_TEMPERATURE, DICTIONARY\_LAST\_ACCESSED. [Page](https://learn.microsoft.com/en-us/dax/info-storagetablecolumns-function-dax)

### INFO.STORAGETABLECOLUMNSEGMENTS

Columns: DATABASE\_NAME, CUBE\_NAME, MEASURE\_GROUP\_NAME, DIMENSION\_NAME, TABLE\_ID, COLUMN\_ID, SEGMENT\_NUMBER, TABLE\_PARTITION\_NUMBER, RECORDS\_COUNT, ALLOCATED\_SIZE, USED\_SIZE, COMPRESSION\_TYPE, BITS\_COUNT, BOOKMARK\_BITS\_COUNT, VERTIPAQ\_STATE, ISPAGEABLE, ISRESIDENT, TEMPERATURE, LAST\_ACCESSED. [Page](https://learn.microsoft.com/en-us/dax/info-storagetablecolumnsegments-function-dax)

### INFO.STORAGETABLES

Columns: Database\_Name, Cube\_Name, Measure\_Group\_Name, Dimension\_Name, Table\_ID, Table\_Partitions\_Count, Hint\_Table\_Type, Rows\_Count, RIViolation\_Count. [Page](https://learn.microsoft.com/en-us/dax/info-storagetables-function-dax)

### INFO.TABLEPERMISSIONS

Columns: ID, RoleID, TableID, FilterExpression, ModifiedTime, State, ErrorMessage, MetadataPermission. [Page](https://learn.microsoft.com/en-us/dax/info-tablepermissions-function-dax)

### INFO.TABLES

Columns: ID, ModelID, Name, DataCategory, Description, IsHidden, TableStorageID, ModifiedTime, StructureModifiedTime, SystemFlags, ShowAsVariationsOnly, IsPrivate, DefaultDetailRowsDefinitionID, AlternateSourcePrecedence, RefreshPolicyID, CalculationGroupID, ExcludeFromModelRefresh, LineageTag, SourceLineageTag, SystemManaged. [Page](https://learn.microsoft.com/en-us/dax/info-tables-function-dax)

### INFO.TABLESTORAGES

Columns: ID, TableID, Name, Version, Settings, RIViolationCount, StorageFolderID. [Page](https://learn.microsoft.com/en-us/dax/info-tablestorages-function-dax)

### INFO.USERDEFINEDFUNCTIONS

Columns: ID, ModelID, Name, Description, Expression, IsHidden, State, ErrorMessage, ModifiedTime, StructureModifiedTime, LineageTag, SourceLineageTag. [Page](https://learn.microsoft.com/en-us/dax/info-userdefinedfunctions-function-dax)

### INFO.VARIATIONS

Columns: ID, ColumnID, Name, Description, RelationshipID, DefaultHierarchyID, DefaultColumnID, IsDefault. [Page](https://learn.microsoft.com/en-us/dax/info-variations-function-dax)
