# Power Query: web address functions

`optional` means you can leave the argument out. `nullable` means it can be null.

### Uri.BuildQueryString

Turns a record into the query part of a web address.

```powerquery
Uri.BuildQueryString(query as record) as text
```

**Example:**

```powerquery
Uri.BuildQueryString([year = "2025", q = "green tea"])
```

Result: `"year=2025&q=green%20tea"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/uri-buildquerystring)

### Uri.Combine

Joins a base address and a relative one.

```powerquery
Uri.Combine(baseUri as text, relativeUri as text) as text
```

**Example:**

```powerquery
Uri.Combine("https://example.com/api/", "sales")
```

Result: `"https://example.com/api/sales"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/uri-combine)

### Uri.EscapeDataString

Encodes special characters for a web address.

```powerquery
Uri.EscapeDataString(data as text) as text
```

**Example:**

```powerquery
Uri.EscapeDataString("green tea & cake")
```

Result: `"green%20tea%20%26%20cake"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/uri-escapedatastring)

### Uri.Parts

Splits a web address into host, path, query and so on.

```powerquery
Uri.Parts(absoluteUri as text) as record
```

**Example:**

```powerquery
Uri.Parts("https://example.com/api?year=2025")
```

Result: `[Scheme = "https", Host = "example.com", Port = 443, Path = "/api", Query = [year = "2025"], Fragment = "", UserName = "", Password = ""]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/uri-parts)
