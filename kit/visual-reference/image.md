# `image`

## Fields (keys under `query.queryState`)

None. This visual takes no data fields.

## Formatting (keys under `visual.objects`)

### `general`

| Property | Type | Meaning |
| --- | --- | --- |
| `imageUrl` | unknown |  |

### `image`

| Property | Type | Meaning |
| --- | --- | --- |
| `sourceType` | enum: `image`, `imageUrl`, `imageData` | Image source |
| `sourceUrl` | unknown | Image URL |
| `sourceFile` | image | Upload a file |
| `sourceField` | unknown | Data |
| `fit` | enum: `Fit`, `Stretch`, `Fill`, `Normal` | Image fit |
| `height` | integer | Image height |
| `transparency` | numeric | Transparency |
| `effects` | bool | Image effects |
| `exposure` | integer | Exposure |
| `contrast` | integer | Contrast |
| `saturation` | integer | Saturation |
| `blur` | integer | Blur |
| `altText` | text | Alt text |
| `cornerRadius` | integer | Rounded corners |
| `cornerRadiusAdvanced` | bool | Individual corners |
| `cornerRadiusLeftTop` | integer | Top left corner |
| `cornerRadiusRightTop` | integer | Top right corner |
| `cornerRadiusLeftBottom` | integer | Bottom left corner |
| `cornerRadiusRightBottom` | integer | Bottom right corner |
| `backgroundEnabled` | bool | Show background |
| `backgroundColor` | fill | Background color |
| `backgroundTransparency` | numeric | Transparency: Background color transparency |
| `strokeShow` | bool | Show |
| `strokeWidth` | numeric | Width |
| `strokeColor` | fill | Color |
| `strokeTransparency` | numeric | Transparency |
| `strokePattern` | enum: `solid`, `dashed`, `dotted` | Line style |

### `imageScaling`

| Property | Type | Meaning |
| --- | --- | --- |
| `imageScalingType` | enum: `Normal`, `Fit`, `Fill` | Scaling |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
