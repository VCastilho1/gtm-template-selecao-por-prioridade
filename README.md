# Castnexo Priority Selection: Google Tag Manager variable

A Custom Template variable for **Google Tag Manager (Web)** that returns the
**first filled-in value** from a list of variables ordered by priority. If the
first one is empty, it checks the next ones until it finds a valid value.

## What it does

A common situation in tracking: the same piece of data can come from different
sources (dataLayer, cookie, URL parameter, DOM), and not all of them are always
filled in. Instead of chaining variables with custom logic, you give this
variable the list in order of priority and it returns the first valid one.

Example: `dataLayer.email` → `email cookie` → `form field`. The variable
returns the first one that has a value.

## Configuration

| Field | Description |
|-------|-------------|
| Variable list | A table with the variables in order of priority. The first filled-in one is returned. |
| Convert to lowercase and remove accents | When enabled, converts the text to lowercase and removes accents. |
| Remove whitespace | When enabled, removes spaces, tabs and line breaks. |

A value counts as filled in when it is not empty, `null`, `undefined` or
`NaN`. When no variable is filled in, the variable returns an empty string.

Masked values are skipped too. Any text that contains `*` (such as
`+5511*******99` or `V***us`) counts as not filled in, and the variable moves
on to the next one in the list. This keeps a value that the page has obscured
from being sent as if it were the real one.

## Permissions

None. The variable does not access cookies, inject scripts or send requests.

## License

Apache License 2.0. See [LICENSE](LICENSE).

## Author

Developed by Vinicius Castilho, [castnexo.com.br](https://castnexo.com.br)
