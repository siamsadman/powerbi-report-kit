# Translations and perspectives

Both example files loaded in Desktop and the model held the right values (**Tested**). Desktop itself always shows the original names, so how they look to readers wasn't tested.

## Translations

A report in several languages has three parts:

| Part | How |
| --- | --- |
| Table, column and measure names | A translation file, below |
| Titles and labels | A measure that picks the language, below |
| The data, such as product names | One column per language in the source, and a [field parameter](../data-and-model/modeling-and-dax.md) to choose |

**Can't be translated:** text typed into text boxes and buttons, and page tab names. Use a measure for labels, and hide the tabs.

### Names (Tested)

`definition/cultures/fr-FR.tmdl`:

```tmdl
cultureInfo fr-FR
	translations
		model Model
			table Sales
				caption: Ventes
				measure Revenue
					caption: Chiffre d'affaires
					description: Montant des ventes
			table Product
				caption: Produit
				column Category
					caption: Catégorie
```

- Add `ref cultureInfo fr-FR` to `model.tmdl`.
- Use the original names after `table`, `column` and `measure`.
- To list what's loaded, run `EVALUATE INFO.OBJECTTRANSLATIONS()`.
- Leave out the model's own language. It already uses the original names.
- Add each variant you need: `fr-FR`, `fr-BE`, `fr-CA`. Someone with `fr-CA` gets French measure names from `fr-FR`, but table and column names fall back to the original.

### Labels

```dax
Report Title =
SWITCH(
    USERCULTURE(),
    "fr-FR", "Ventes par produit",
    "de-DE", "Verkäufe nach Produkt",
    "Sales by product"
)
```

Use it as a visual's title, or in a card. This only works in measures. In a calculated column or table, `USERCULTURE` gives the model's own language.

### Good to know

- The reader's browser sets the language. To test, add `language=fr-FR` to the report's web address. This doesn't work in the mobile apps.
- For dates, use a format such as **Short Date**, which follows the reader's country by itself.

## Perspectives

A perspective is a shorter list of fields. Its main use is **Personalize visuals**, where readers change a chart themselves and shouldn't have to search through everything.

**It isn't security.** Anyone can still reach the other fields. See [security.md](security.md).

`definition/perspectives/Simple.tmdl` (Tested):

```tmdl
perspective Simple

	perspectiveTable Sales

		perspectiveMeasure Revenue

	perspectiveTable Product

		perspectiveColumn Category

		perspectiveColumn Product
```

- Add `ref perspective Simple` to `model.tmdl`.
- To include a whole table, put `includeAll: True` under `perspectiveTable`. For a hierarchy, use `perspectiveHierarchy`. These two come from Learn and weren't tested.

To use it: turn on **Personalize visuals** in **Options > Current file > Report settings**, then pick the perspective in the page's **Format** pane under **Personalize visual**.

## Sources (read 2026-12-13)

- [Planning translations](https://learn.microsoft.com/en-us/power-bi/guidance/multiple-language-translation) and [languages and countries](https://learn.microsoft.com/en-us/power-bi/guidance/multiple-language-locale)
- [Personalize visuals and perspectives](https://learn.microsoft.com/en-us/power-bi/create-reports/power-bi-personalize-visuals)
