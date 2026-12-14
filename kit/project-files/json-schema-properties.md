# JSON schema properties, file by file

Every property allowed in each JSON file of a Power BI project, which ones are needed, and the allowed values. For the schema addresses, versions and how to check a file, read [json-schemas.md](json-schemas.md) first.

**Where it comes from:** made by script on 2026-12-13 from [Microsoft's published schemas](https://github.com/microsoft/json-schemas). Names, values and "needed" are exact. The explanations are ours.

- **Only these properties are allowed**, except in `.platform`. One extra or misspelled name stopped the report from opening (Tested on `page.json` and `definition.pbism`).
- `code` in the Values column means only those values work. Capitals matter.
- "Block" means it holds more properties, shown below it. "A field" is written as in [writing-visuals.md](../report/writing-visuals.md).
- Values marked as deprecated by Microsoft are left out.

| File | Go to |
| --- | --- |
| `<Name>.pbip` | [.pbip](#pbip) |
| `.platform` | [.platform](#platform) |
| `definition.pbir` | [definition.pbir](#definitionpbir) |
| `definition.pbism` | [definition.pbism](#definitionpbism) |
| `version.json` | [version.json](#versionjson) |
| `report.json` | [report.json](#reportjson) |
| `reportExtensions.json` | [reportExtensions.json](#reportextensionsjson) |
| `pages.json` | [pages.json](#pagesjson) |
| `page.json` | [page.json](#pagejson) |
| `visual.json` | [visual.json](#visualjson) |
| `mobile.json` | [mobile.json](#mobilejson) |
| `bookmarks.json`, `<name>.bookmark.json` | [Bookmarks](#bookmarks) |
| Filters, inside several files | [filterConfig](#filterconfig) |
| Files in `.pbi/`, `modelReference.json`, `Copilot/` | [Other files](#other-files) |

## .pbip

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `$schema` | **Yes** | Address | The schema for this file |
| `version` | **Yes** | Text | `1.0` |
| `artifacts` | **Yes** | List | List with one `{ "report": { "path": "Name.Report" } }`. Use `/` in the path |
| `settings` |  | Block | `enableAutoRecovery`: true or false |

## .platform

Written by Desktop and Fabric. One in each `.Report` and `.SemanticModel` folder.

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `$schema` | **Yes** | Address | The schema for this file |
| `metadata` | **Yes** | Block | Below |
| `config` | **Yes** | Block | Below |

`metadata`:

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `type` | **Yes** | Text | `Report` or `SemanticModel` |
| `displayName` | **Yes** | Text | Name shown online |
| `description` |  | Text | Description |
| `sensitivityLabelId` |  | Text | Sensitivity label. Needs version 2.1.0 of the schema |

`config`:

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `version` | **Yes** | Text | `2.0` |
| `logicalId` | **Yes** | Text | ID that links the folder to the item online. Must be different in every item |

## definition.pbir

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `$schema` | **Yes** | Address | The schema for this file |
| `version` | **Yes** | Text | `4.0` for a report in separate files. `1.0` allows only the old single file |
| `datasetReference` | **Yes** | Block | Which semantic model to use. **Exactly one** of the two below |

| Inside `datasetReference` | Holds | Use it for |
| --- | --- | --- |
| `byPath` | `path`: such as `../Sales.SemanticModel` | A model in the same project |
| `byConnection` | `connectionString` | A model that's already online |

## definition.pbism

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `$schema` | **Yes** | Address | The schema for this file |
| `version` | **Yes** | Text | `4.0` or higher for TMDL. `1.0` allows only `model.bim`; with a `definition/` folder the project didn't open (Tested) |
| `settings` |  | Block | Below. Can be `{}` |

`settings`:

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `qnaEnabled` |  | True/false | Whether Q&A is on |
| `qnaLsdlSharingPermissions` |  | `0`, `1` | Who may get the model's synonyms: `0` people with read access, `1` everyone in the company |

## version.json

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `$schema` | **Yes** | Address | The schema for this file |
| `version` | **Yes** | Text | Version of the report format, such as `2.0.0`. The last number is always 0 |

## report.json

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `$schema` | **Yes** | Address | The schema for this file |
| `themeCollection` | **Yes** | Block | The themes in use. Below |
| `filterConfig` |  | [Filters](#filterconfig) | Filters on all pages |
| `objects` |  | Block | Formatting. `outspacePane` (`expanded`, `visible`) and `section` (`verticalAlignment`) |
| `reportSource` |  | `Default`, `SharePoint`, `Teams`, `QuickCreate`, `EmbedQuickCreate`, `Datamart`, `DataExplore` | How the report was made. Leave out |
| `publicCustomVisuals` |  | List of text | Names of AppSource visuals |
| `resourcePackages` |  | List | Every theme and image file in use. Below |
| `organizationCustomVisuals` |  | List | Visuals from the company's own store: `name`, `path`, `disabled` |
| `annotations` |  | List | Your own notes: `name` and `value`. Desktop ignores them |
| `dataSourceVariables` |  | Text | Changed source variables |
| `settings` |  | Block | Report settings. Below |
| `slowDataSourceSettings` |  | Block | Apply buttons for slow sources. Below |

**`themeCollection`** holds `baseTheme` and, if you have one, `customTheme`. Both have:

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `name` | **Yes** | Text | Theme name. For a custom theme, the file name |
| `reportVersionAtImport` | **Yes** | Block | Three texts: `visual`, `page` and `report`, each a schema version such as `2.11.0` |
| `type` | **Yes** | `RegisteredResources`, `SharedResources` | `SharedResources` for Microsoft's, `RegisteredResources` for yours |

**Each entry in `resourcePackages`:**

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `name` | **Yes** | Text | Same as the type |
| `type` | **Yes** | `CustomVisual`, `RegisteredResources`, `SharedResources`, `OrganizationalStoreCustomVisual` | Kind of package |
| `items` | **Yes** | List | The files. Below |
| `id` |  | Number | Number. Leave out |
| `disabled` |  | True/false | Turns it off |

**Each entry in `items`:**

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `name` | **Yes** | Text | Name used elsewhere in the report |
| `path` | **Yes** | Text | File name inside the package folder |
| `type` | **Yes** | `CustomVisualJavascript`, `CustomVisualsCss`, `CustomVisualScreenshot`, `CustomVisualIcon`, `CustomVisualWatermark`, `CustomVisualMetadata`, `Image`, `ShapeMap`, `CustomTheme`, `BaseTheme`, `DashboardTheme`, `DashboardBaseTheme`, `HighContrastTheme`, `AppNavigation`, `AppTheme`, `AppBaseTheme` | Kind of file. Mostly `CustomTheme`, `BaseTheme`, `Image` or `ShapeMap` |
| `id` |  | Number | Number. Leave out |

**`settings`:**

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `isPersistentUserStateDisabled` |  | True/false | Don't remember each reader's filter choices |
| `hideVisualContainerHeader` |  | True/false | Hide the icons above visuals for readers |
| `useStylableVisualContainerHeader` |  | True/false | Use the modern header that can be formatted |
| `exportDataMode` |  | `AllowSummarized`, `AllowSummarizedAndUnderlying`, `None` | What readers may export |
| `isReportAnnotationsDisabled` |  | True/false | Turn comments off |
| `defaultFilterActionIsDataFilter` |  | True/false | Clicking a bar filters other visuals instead of highlighting them |
| `defaultDrillFilterOtherVisuals` |  | True/false | Drilling in one visual filters the others |
| `useCrossReportDrillthrough` |  | True/false | Allow drill-through from other reports |
| `allowChangeFilterTypes` |  | True/false | Readers may change the filter type |
| `allowInlineExploration` |  | True/false | Readers may personalise visuals |
| `useEnhancedTooltips` |  | True/false | Modern tooltips |
| `useScaledTooltips` |  | True/false | Tooltips grow with zoom |
| `filterPaneHiddenInEditMode` |  | True/false | Hide the filter pane. The name says edit mode, the schema says view mode |
| `disableFilterPaneSearch` |  | True/false | No search box in the filter pane |
| `pagesPosition` |  | `PagesPane`, `Bottom` | Where page tabs show |
| `allowAutomatedInsightsNotification` |  | True/false | Look for insights after refresh |
| `useDefaultAggregateDisplayName` |  | True/false | Show "Sum of" in names |
| `enableDeveloperMode` |  | True/false | For people building visuals |
| `pauseQueries` |  | True/false | Don't query while editing |
| `queryLimitOption` |  | `None`, `Shared`, `Premium`, `SQLServerAS`, `AzureAS`, `Custom`, `Auto` | Copy the query limits of a service |
| `customMemoryLimit` |  | Text | Used with `Custom` |
| `customTimeoutLimit` |  | Text | Used with `Custom` |
| `fieldParameterReportSettings` |  | Block | `skipHierarchyLevelPersistence`: true or false |
| `defaultDataExplorePerspective` |  | Text | Default [perspective](../sharing/translations-and-perspectives.md#perspectives) |
| `locale` |  | Text | Language of the report, over the reader's own |
| `defaultDisplayUnitsToNone` |  | True/false | Show full numbers instead of K and M |

**`slowDataSourceSettings`:**

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `isCrossHighlightingDisabled` |  | True/false | Turn highlighting off |
| `isSlicerSelectionsButtonEnabled` |  | True/false | Apply button on slicers |
| `isFilterSelectionsButtonEnabled` |  | True/false | Apply button on filters |
| `isFieldWellButtonEnabled` |  | True/false | Apply button when changing fields |
| `isApplyAllButtonEnabled` |  | True/false | One button for everything |

## reportExtensions.json

Measures that live in the report, not in the model. Needed when the model is online and can't be edited.

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `$schema` | **Yes** | Address | The schema for this file |
| `name` | **Yes** | Text | Name, such as `extension` |
| `entities` |  | List | One per table: `name` (needed, must match a table in the model) and `measures` |

**Each measure:**

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `name` | **Yes** | Text | Must not be used in the model already |
| `dataType` | **Yes** | `Binary`, `Boolean`, `Date`, `DateTime`, `DateTimeZone`, `Decimal`, `Double`, `Duration`, `Integer`, `Json`, `None`, `Null`, `Text`, `Time`, `Variant` | Type of the result |
| `expression` | **Yes** | Text | The DAX |
| `dataCategory` |  | Text | Such as `ImageUrl` |
| `hidden` |  | True/false | Hide it |
| `formatString` |  | Text | How it looks |
| `measureTemplate` |  | Block | Set by quick measures. Leave out |
| `description` |  | Text | Description |
| `displayFolder` |  | Text | Folder |
| `annotations` |  | List | Your own notes |
| `references` |  | Block | Measures it uses. Desktop fills this in |

## pages.json

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `$schema` | **Yes** | Address | The schema for this file |
| `pageOrder` |  | List of text | Folder names in order. Pages not listed come after, by display name |
| `activePageName` |  | Text | Page that opens first |
| `landingPageName` |  | Text | Page that **always** opens first, for everyone. Wins over `activePageName`. Needs version 1.1.0 |

## page.json

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `$schema` | **Yes** | Address | The schema for this file |
| `name` | **Yes** | Text | Unique in the report. Same as the folder |
| `displayName` | **Yes** | Text | Text on the tab |
| `displayOption` | **Yes** | `FitToPage`, `FitToWidth`, `ActualSize` | How the page fits the window |
| `height` |  | Number | In pixels. Always write it, even though the schema can't demand it |
| `width` |  | Number | In pixels. Always write it |
| `filterConfig` |  | [Filters](#filterconfig) | Filters on this page |
| `pageBinding` |  | Block | Makes it a drill-through or tooltip page. Below |
| `objects` |  | Block | Page formatting. Below |
| `type` |  | `Drillthrough`, `Tooltip` | Special use |
| `visibility` |  | `AlwaysVisible`, `HiddenInViewMode` | `HiddenInViewMode` hides the tab |
| `visualInteractions` |  | List | Who filters whom. Below |
| `autoPageGenerationConfig` |  | Block | Left by auto-created reports. Don't write it |
| `annotations` |  | List | Your own notes: `name` and `value` |
| `howCreated` |  | `Default`, `Copilot` | Leave out |

**`pageBinding`** (working examples: [page-features.md](../report/page-features.md)):

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `name` | **Yes** | Text | Unique in the report |
| `type` | **Yes** | `Default`, `Drillthrough`, `Tooltip` | What the page is for |
| `referenceScope` |  | `Default`, `CrossReport` | `CrossReport` allows drill-through from other reports |
| `parameters` |  | List | Fields that are passed in. Below |
| `acceptsFilterContext` |  | `Default`, `None` | `None` ignores the filters of the page you came from |

**Each entry in `parameters`:**

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `name` | **Yes** | Text | Unique in the report |
| `boundFilter` |  | Text | Name of the page filter it sets |
| `asAggregation` |  | True/false | Use the summarised value |
| `qnaSingleSelectRequired` |  | True/false | Needs exactly one value |
| `fieldExpr` |  | A field | The field |

**Each entry in `visualInteractions`:**

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `source` | **Yes** | Text | Name of the visual that's clicked |
| `target` | **Yes** | Text | Name of the visual that reacts |
| `type` | **Yes** | `Default`, `DataFilter`, `HighlightFilter`, `NoFilter` | What happens |

**`objects`:**

| Object | Properties |
| --- | --- |
| `pageInformation` | `pageInformationName`, `pageInformationQnaPodEnabled`, `pageInformationAltName`, `pageInformationType` |
| `pageSize` | `pageSizeTypes`, `pageSizeWidth`, `pageSizeHeight` |
| `background` | `color`, `image`, `transparency` |
| `displayArea` | `verticalAlignment` |
| `outspace` | `color`, `image`, `transparency` |
| `outspacePane` | `backgroundColor`, `transparency`, `foregroundColor`, `titleSize`, `searchTextSize`, `headerSize`, `fontFamily`, `border`, `borderColor`, `checkboxAndApplyColor`, `inputBoxColor`, `width` |
| `filterCard` | `backgroundColor`, `transparency`, `border`, `borderColor`, `foregroundColor`, `textSize`, `fontFamily`, `inputBoxColor` |
| `pageRefresh` | `show`, `refreshType`, `duration`, `dialogLauncher`, `measure`, `checkEvery` |
| `personalizeVisual` | `show`, `perspectiveRef`, `applyToAllPages` |

`outspace` is the area around the page, `outspacePane` the filter pane, `filterCard` one filter in it.

## visual.json

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `$schema` | **Yes** | Address | The schema for this file |
| `name` | **Yes** | Text | Unique on the page. Same as the folder |
| `position` | **Yes** | Block | Below |
| `visual` |  | Block | A chart or other visual. Below |
| `visualGroup` |  | Block | A group instead of a visual. Below. Use one of the two |
| `parentGroupName` |  | Text | Name of the group it's in |
| `filterConfig` |  | [Filters](#filterconfig) | Filters on this visual |
| `isHidden` |  | True/false | Hides it |
| `annotations` |  | List | Your own notes: `name` and `value` |
| `howCreated` |  | `Default`, `Copilot`, `CheckboxTickedInFieldList`, `DraggedToCanvas`, `VisualTypeIconClicked`, `DraggedToFieldWell`, `InsertVisualButton`, `WhatIfParameterControl`, `QnaAppBar`, `QnaDoubleClick`, `QnaKeyboardShortcut`, `FieldParameterControl`, `CanvasBackgroundContextMenu`, `ContextMenuPaste`, `CopyPaste`, `SummarizeVisualContainer` | Leave out |

**`position`:**

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `x` | **Yes** | Number | Left edge, in pixels |
| `y` | **Yes** | Number | Top edge |
| `height` | **Yes** | Number | Height |
| `width` | **Yes** | Number | Width |
| `z` |  | Number | Higher is in front |
| `tabOrder` |  | Number | Order for the Tab key |
| `angle` |  | Number | Rotation |

**`visualGroup`:**

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `displayName` | **Yes** | Text | Name shown in the Selection pane |
| `groupMode` | **Yes** | `ScaleMode`, `ScrollMode` | Shrink to fit, or scroll |
| `objects` |  | Block | Formatting: `background`, `lockAspect`, `general` |

**`visual`:**

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `visualType` | **Yes** | Text | Such as `barChart`. [All types](../visual-reference/index.md) |
| `autoSelectVisualType` |  | True/false | Let Power BI choose the type |
| `query` |  | Block | The data. Below |
| `expansionStates` |  | List | Which rows of a matrix are open |
| `objects` |  | Block | Formatting of the visual itself. [Names per visual](../visual-reference/index.md) |
| `visualContainerObjects` |  | Block | Formatting of the frame. Below |
| `syncGroup` |  | Block | For slicers on several pages. Below |
| `drillFilterOtherVisuals` |  | True/false | Drilling here filters the others |

**`query`:**

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `queryState` | **Yes** | Block | One block per field slot, such as `Category` or `Y`. Below |
| `sortDefinition` |  | Block | `sort`: a list of `field` and `direction` (`Ascending` or `Descending`). `isDefaultSort`: true/false |
| `options` |  | Block | Sampling for line and scatter charts |
| `isDrillDisabled` |  | True/false | For some custom visuals |

**Each field slot in `queryState`:**

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `projections` | **Yes** | List | The fields. Below |
| `showAll` |  | True/false | Also show items without data |
| `fieldParameters` |  | List | For a [field picker](../report/page-features.md#field-picker): `parameterExpr`, `index`, `length` |

**Each entry in `projections`:**

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `field` | **Yes** | A field | The column or measure |
| `queryRef` | **Yes** | Text | Unique in the visual, such as `Sales.Revenue` |
| `nativeQueryRef` |  | Text | Name used by visual calculations |
| `displayName` |  | Text | Another name to show |
| `format` |  | Text | Another number format |
| `active` |  | True/false | Level shown now, when drilling |
| `hidden` |  | True/false | Used only by visual calculations |

**`syncGroup`:**

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `groupName` | **Yes** | Text | Same name on every slicer that belongs together |
| `fieldChanges` |  | True/false | Also sync a change of field |
| `filterChanges` |  | True/false | Sync the choice |

**`visualContainerObjects`:**

| Object | Properties |
| --- | --- |
| `title` | `show`, `text`, `heading`, `titleWrap`, `fontColor`, `background`, `alignment`, `fontSize`, `bold`, `italic`, `underline`, `fontFamily` |
| `subTitle` | `show`, `text`, `heading`, `titleWrap`, `fontColor`, `alignment`, `fontSize`, `bold`, `italic`, `underline`, `fontFamily` |
| `divider` | `ignorePadding`, `show`, `color`, `width`, `style` |
| `spacing` | `customizeSpacing`, `verticalSpacing`, `spaceBelowTitle`, `spaceBelowSubTitle`, `spaceBelowTitleArea`, `spaceAbovePlotArea`, `spaceAboveDivider`, `spaceAboveSubtitle` |
| `background` | `show`, `color`, `transparency` |
| `padding` | `top`, `bottom`, `left`, `right` |
| `lockAspect` | `show` |
| `general` | `x`, `y`, `width`, `height`, `altText`, `allowBinnedLineSample`, `allowOverlappingPointsSample`, `keepLayerOrder` |
| `border` | `show`, `color`, `radius`, `width` |
| `dropShadow` | `show`, `preset`, `position`, `color`, `transparency`, `shadowSpread`, `shadowBlur`, `angle`, `shadowDistance` |
| `visualLink` | `show`, `type`, `bookmark`, `disabledTooltip`, `drillthroughSection`, `enabledTooltip`, `qna`, `suppressDefaultTooltip`, `showDefaultTooltip`, `navigationSection`, `tooltip`, `tooltipPlaceholderText`, `webUrl`, `dataFunction` |
| `visualTooltip` | `show`, `type`, `section`, `titleFontColor`, `valueFontColor`, `fontSize`, `bold`, `italic`, `underline`, `fontFamily`, `background`, `transparency`, `actionFontColor`, `themedTitleFontColor`, `themedBackground`, `themedValueFontColor`, `showTooltipFieldsOnly`, `showSentenceFormat`, `sentenceTemplate`, `showChartSpecificTooltips`, `showValuesInBold` |
| `stylePreset` | `name` |
| `visualHeader` | `show`, `background`, `border`, `transparency`, `foreground`, `showVisualInformationButton`, `showVisualWarningButton`, `showVisualErrorButton`, `showDrillRoleSelector`, `showDrillUpButton`, `showDrillToggleButton`, `showDrillDownLevelButton`, `showDrillDownExpandButton`, `showPinButton`, `showFilterRestatementButton`, `showFocusModeButton`, `showCopyVisualImageButton`, `showSeeDataLayoutToggleButton`, `showOptionsMenu`, `showCommentButton`, `showTooltipButton`, `showPersonalizeVisualButton`, `showSmartNarrativeButton`, `showSetAlertButton`, `showFollowVisualButton`, `showCopilotSummaryButton` |
| `visualHeaderTooltip` | `type`, `section`, `text`, `titleFontColor`, `fontSize`, `fontFamily`, `bold`, `italic`, `underline`, `background`, `transparency`, `themedTitleFontColor`, `themedBackground` |

## mobile.json

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `$schema` | **Yes** | Address | The schema for this file |
| `position` | **Yes** | Block | Place on the phone page. The same properties as in [visual.json](#visualjson) |
| `objects` |  | Block | Formatting only for phones |
| `visualContainerObjects` |  | Block | Frame formatting only for phones |

## Bookmarks

**`bookmarks.json`** holds the order:

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `$schema` | **Yes** | Address | The schema for this file |
| `items` | **Yes** | List | One per bookmark, `{ "name": "…" }`, or a group with `name`, `displayName` and `children` (a list of names). A group needs all three |

**`<name>.bookmark.json`:**

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `$schema` | **Yes** | Address | The schema for this file |
| `displayName` | **Yes** | Text | Name readers see |
| `name` | **Yes** | Text | Unique. Same as the file name |
| `explorationState` | **Yes** | Block | What the bookmark restores. Below |
| `options` |  | Block | What it leaves alone. Below |

**`options`:**

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `applyOnlyToTargetVisuals` |  | True/false | Change only the visuals listed |
| `targetVisualNames` |  | List of text | The visuals |
| `suppressActiveSection` |  | True/false | Don't change the page |
| `suppressData` |  | True/false | Don't change filters and slicers |
| `suppressDisplay` |  | True/false | Don't show or hide anything |

**`explorationState`:**

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `version` | **Yes** | Text | `1.3` in the example |
| `activeSection` | **Yes** | Text | Page name |
| `sections` | **Yes** | Block | One block per page name. Each holds `visualContainers` (needed), `filters` and `visualContainerGroups` |
| `filters` |  | Block | Report filters |
| `objects` |  | Block | Formatting changes |
| `dataSourceVariables` |  | Text | Changed source variables |

**Each visual in `visualContainers`** can hold `filters`, `highlight` and `singleVisual`. In `singleVisual`, `"display": { "mode": … }` takes one of: `maximize`, `spotlight`, `elevation`, `hidden`.

## filterConfig

Used in `report.json`, `page.json` and `visual.json`. Working examples: [writing-visuals.md](../report/writing-visuals.md).

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `filters` |  | List | The filters. Below |
| `filterSortOrder` |  | `Ascending`, `Descending`, `Custom` | Order in the filter pane. `Custom` uses `ordinal` |

**Each filter:**

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `name` | **Yes** | Text | Unique in the **whole report** |
| `displayName` |  | Text | Another name to show |
| `ordinal` |  | Number | Position, with `Custom` order |
| `field` |  | A field | The field |
| `type` |  | `Categorical`, `Range`, `Advanced`, `Passthrough`, `TopN`, `Include`, `Exclude`, `RelativeDate`, `Tuple`, `RelativeTime`, `VisualTopN` | Kind of filter |
| `filter` |  | A filter | The condition. Leave out for an empty filter |
| `restatement` |  | Text | Own description. Only for `Passthrough` |
| `howCreated` |  | `Auto`, `User`, `Drill`, `Include`, `Exclude`, `Drillthrough` | `User` for filters you add |
| `isHiddenInViewMode` |  | True/false | Readers don't see it |
| `isLockedInViewMode` |  | True/false | Readers see it but can't change it |
| `objects` |  | Block | `general`: `requireSingleSelect`, `isInvertedSelectionMode` |

## Other files

Desktop writes these. Don't create them by hand.

### `.Report/.pbi/localSettings.json`

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `$schema` | **Yes** | Address | The schema for this file |
| `remoteArtifacts` |  | List | IDs of the published copies |
| `securityBindingsSignature` |  | Text | Signature that keeps your earlier approvals. Desktop resets them if it doesn't match |

### `.SemanticModel/.pbi/localSettings.json`

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `$schema` | **Yes** | Address | The schema for this file |
| `userConsent` |  | Block | Features you said yes to |
| `remoteArtifacts` |  | List | IDs of the published copies |
| `securityBindingsSignature` |  | Text | Signature that keeps your earlier approvals. Desktop resets them if it doesn't match |
| `remoteModelingObjectId` |  | Text | ID of an online model being edited |

### `.SemanticModel/.pbi/editorSettings.json`

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `$schema` | **Yes** | Address | The schema for this file |
| `showHiddenFields` |  | True/false | Show hidden fields |
| `autodetectRelationships` |  | True/false | Find relationships by itself when a table is added |
| `parallelQueryLoading` |  | True/false | Load several queries at once |
| `typeDetectionEnabled` |  | True/false | Guess column types |
| `relationshipImportEnabled` |  | True/false | Copy relationships from the source on first load |
| `relationshipRefreshEnabled` |  | True/false | Update relationships on refresh |
| `runBackgroundAnalysis` |  | True/false | Load previews in the background |
| `shouldNotifyUserOfNameConflictResolution` |  | True/false | Warn when names are changed automatically |

### `.SemanticModel/.pbi/unappliedChanges.json`

Power Query edits that weren't applied yet. Apply or discard them in Desktop. Holds `queries`, `queryGroups`, `culture`, `firewallEnabled` and `conceptualSchemaSettings`; only `$schema` is needed.

### `.SemanticModel/modelReference.json`

Points to a model in Analysis Services instead of holding one.

| Property | Needed | Values | What it does |
| --- | --- | --- | --- |
| `$schema` | **Yes** | Address | The schema for this file |
| `connectionType` | **Yes** | Text | Kind of connection |
| `connectionString` |  | Text | Where the model is |
| `isMultiDimentional` |  | True/false | True for a cube. The misspelling is Microsoft's |

### `.SemanticModel/Copilot/`

Settings for Copilot. The schemas are published, but Learn's page on the semantic model folder doesn't describe the files. Set them in Desktop with **Prep data for AI**.

## Sources (read 2026-12-13)

- [Schemas on GitHub](https://github.com/microsoft/json-schemas/tree/main/fabric)
- Versions used: pbip 1.0.0, platform 2.1.0, definition.pbir 2.0.0, definition.pbism 1.0.0, report 3.3.0, page 2.1.0, pages 1.1.0, visual 2.13.0 (with visual configuration 2.8.0), mobile 2.8.0, bookmark 2.1.0, bookmarks 1.0.0, filters 1.3.0, report extensions 1.0.0
