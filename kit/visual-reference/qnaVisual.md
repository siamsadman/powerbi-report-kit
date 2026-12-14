# `qnaVisual`

> **Don't use in new reports.** Use instead: nothing; Q&A is going away.

## Fields (keys under `query.queryState`)

None. This visual takes no data fields.

## Formatting (keys under `visual.objects`)

### `inputBox`

| Property | Type | Meaning |
| --- | --- | --- |
| `background` | fill | Background color: Adjust the background color for the question field. |
| `questionFontColor` | fill | Question font color: Adjust the font color for the text within the question field. |
| `questionFontSize` | formatting | Question font size: Adjust the font size for the text within the question field. |
| `questionBold` | bool | Bold |
| `questionItalic` | bool | Italic |
| `questionUnderline` | bool | Underline |
| `questionFontFamily` | formatting | Question font family: Adjust the font family for the text within the question field. |
| `hoverColor` | fill | Hover color: Adjust the color used to highlight different options in the question field dropdown menu. |
| `acceptedColor` | fill | Accepted underline color: We'll underline the words we understand in this color. |
| `errorColor` | fill | Error underline color: We'll underline the words we don't understand in this color. |
| `warningColor` | fill | Warning underline color: We'll underline the words we're not sure about in this color. |
| `restatementFontColor` | fill | Restatement font color: Adjust the font color for the text below the question field that restates what you've entered. This text only appears if you enter something we don't understand. |
| `restatementFontSize` | formatting | Restatement font size: Adjust the font size for the text below the question field that restates what you've entered. This text only appears if you enter something we don't understand. |
| `restatementFontFamily` | formatting | Restatement font family: Adjust the font family for the text below the question field that restates what you've entered. This text only appears if you enter something we don't understand. |
| `commitButtonBackgroundColor` | fill | Submit button background color: Select a color for the background of the submit button. |

### `suggestions`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `headerFontColor` | fill | Header font color: Adjust the font color for the suggestions header. |
| `headerFontSize` | formatting | Header font size: Adjust the font size for the suggestions header. |
| `headerBold` | bool | Bold |
| `headerItalic` | bool | Italic |
| `headerUnderline` | bool | Underline |
| `headerFontFamily` | formatting | Header font family: Adjust the font family for the suggestions header. |
| `cardBackground` | fill | Card background color: Adjust the background color of the suggestion cards. |
| `cardFontColor` | fill | Card font color: Adjust the font color for the text within the suggestion cards. |
| `cardFontSize` | formatting | Card font size: Adjust the font size for the text within the suggestion cards. |
| `cardBold` | bool | Bold |
| `cardItalic` | bool | Italic |
| `cardUnderline` | bool | Underline |
| `cardFontFamily` | formatting | Card font family: Adjust the font family for the text within the suggestion cards. |

### `hiddenProperties`

| Property | Type | Meaning |
| --- | --- | --- |
| `savedUtterance` | text |  |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
