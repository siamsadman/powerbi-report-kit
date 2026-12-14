# Power Query: error handling functions

`optional` means you can leave the argument out. `nullable` means it can be null.

### Diagnostics.ActivityId

ID of the current query run.

```powerquery
Diagnostics.ActivityId() as nullable text
```

**Example:**

```powerquery
Text.Length(Diagnostics.ActivityId()) > 0
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/diagnostics-activityid)

### Diagnostics.CorrelationId

ID linking incoming and outgoing requests.

```powerquery
Diagnostics.CorrelationId() as nullable text
```

**Example:**

```powerquery
Diagnostics.CorrelationId()
```

Result: empty text.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/diagnostics-correlationid)

### Diagnostics.Trace

Writes a trace message and returns a value.

```powerquery
Diagnostics.Trace(
    traceLevel as number,
    message as anynonnull,
    value as any,
    optional delayed as nullable logical
) as any
```

**Example:**

```powerquery
Diagnostics.Trace(TraceLevel.Information, "Loading", 42)
```

Result: `42`.

- **Values:** [TraceLevel.Type](enumerations.md#traceleveltype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/diagnostics-trace)

### Error.Record

Builds an error to raise with the error keyword.

```powerquery
Error.Record(
    reason as text,
    optional message as nullable text,
    optional detail as any,
    optional parameters as nullable list,
    optional errorCode as nullable text
) as record
```

**Example:**

```powerquery
(try error Error.Record("Bad data", "Quantity is missing"))[Error][Message]
```

Result: `"Quantity is missing"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/error-record)
