# Security: who can see what

How to limit the rows, columns and tables each reader sees. The roles below were **tested** in Desktop. Adding people to roles happens in the Power BI service and wasn't tested.

| I want to | Use |
| --- | --- |
| Show each person only their own rows | Row-level security |
| Hide a column or table completely from some readers | Object-level security |
| Give each audience entirely separate data | Separate models and workspaces |
| Make a long field list shorter | A [perspective](translations-and-perspectives.md#perspectives). It isn't security |

**The rule that catches people out:** roles only limit people with the **Viewer** role, or with read access through an app or a share. Workspace Admins, Members and Contributors see everything.

## Where roles go

One file per role, such as `definition/roles/Food only.tmdl`. Add `ref role 'Food only'` to `model.tmdl`. A role name can't contain a comma.

## Same filter for everyone in a role (Tested)

```tmdl
role 'Food only'
	modelPermission: read

	tablePermission Product = 'Product'[Category] = "Food"
```

- Rows where the formula is true stay. The rest are gone, including from totals. Revenue dropped from 519,351 to 330,853.
- Filter the small table (Product), not the big one (Sales). The relationship carries it over.

## Different rows for each person (Tested)

1. Add a table of who may see what. Here `Access` has the columns `Email` and `Category`, one row per permission.
2. Write one role that looks people up:

```tmdl
role 'By person'
	modelPermission: read

	tablePermission Access = 'Access'[Email] = USERPRINCIPALNAME()

	tablePermission Product = 'Product'[Category] IN CALCULATETABLE(VALUES('Access'[Category]), 'Access'[Email] = USERPRINCIPALNAME())
```

- The first rule hides other people's entries in `Access`. Hide the table from the field list too.
- Viewed as `ana@example.com`, the report showed only Food. Someone who isn't in the table sees nothing, which is the safe result.
- If one person always has one value, a relationship from the access table is simpler and faster than `IN`.
- Test for each value you expect and return nothing otherwise. `IF(USERNAME() = "Worker", …, TRUE())` shows everything to anyone whose value has a typo.

## Hide a column or table (Tested)

```tmdl
role 'No cost'
	modelPermission: read

	tablePermission Sales

		columnPermission 'Cost Amount' = none

	tablePermission Targets
		metadataPermission: none
```

- For someone in this role, the column, the table and their names don't exist.
- **A measure that uses a hidden column fails** with "cannot be determined". Visuals with that measure show an error, so give these readers a page without it.
- Learn writes the column line as `columnPermission 'Cost Amount'` with `metadataPermission: none` under it. Desktop accepts that and saves it as above.
- Smart narrative and quick insights don't work on a model with hidden objects.

## Use one role per person

- With two row roles, a person sees the rows of **both** added together, not only those allowed by both.
- A row role combined with the column-hiding role failed in the test: "The combination of active roles results in a dynamic security configuration that is currently not supported". Put the row filter and the hidden columns in the same role.

## Check a role in Desktop

**Modeling > View as**, then tick the role. To act as someone else, also tick **Other user** and type their address. A bar at the top shows who you're viewing as, with **Stop viewing** at the end.

## After publishing (from Learn, not tested)

1. Open the semantic model's menu (**...**) and choose **Security**.
2. Add people or security groups to each role. Microsoft 365 groups don't work.
3. Use **Test as role** to check. For roles that use `USERPRINCIPALNAME()`, it tests with **your** address, so sign in as the reader for a real check.

- Publishing sends the roles but not the members. Deployment pipelines don't copy members either.
- Readers need **Viewer**, an app, or a share with read access.
- Guests from other companies can have an address like `ana_partner.com#EXT#@company.onmicrosoft.com`. Put `USERPRINCIPALNAME()` in a card and ask them what it shows.
- Reports made public with **Publish to web** can't use roles.
- `USERELATIONSHIP` can fail in a model with roles. A role's filter never travels through an inactive relationship, also not when a measure switches it on.
- Someone with two roles sees the rows of **both**. A strict role doesn't limit a wide one.
- Someone who isn't in the list should see nothing, not everything. Test with such a person too.
- With a live connection to Analysis Services, set the roles up there instead.

## When something looks wrong

| Problem | Likely cause |
| --- | --- |
| A reader sees everything | They're a Contributor or higher, or they're in a second role |
| A reader sees nothing | Their address isn't in the access table, or is spelled differently |
| A filter doesn't reach a table | The relationship is inactive or points the other way |
| Percent of total always shows 100% | Roles also limit the total. Keep the overall total in a separate summary table without a role rule, if readers may know it |

## Sources (read 2026-12-13)

- [Row-level security](https://learn.microsoft.com/en-us/fabric/security/service-admin-row-level-security)
- [Object-level security](https://learn.microsoft.com/en-us/fabric/security/service-admin-object-level-security)
- [Row-level security guidance](https://learn.microsoft.com/en-us/power-bi/guidance/rls-guidance)
- The two-role and inactive-relationship rules: [Microsoft's Power BI authoring guidance](https://github.com/microsoft/skills-for-fabric), version 0.3.25, read 2026-12-14
