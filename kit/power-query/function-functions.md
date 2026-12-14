# Power Query: function functions

`optional` means you can leave the argument out. `nullable` means it can be null.

### Function.From

Makes a function of a given type from one that takes a list.

```powerquery
Function.From(functionType as type, function as function) as function
```

**Example:**

```powerquery
Function.From(type function (a as number, b as number) as number, List.Sum)(2, 3)
```

Result: `5`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/function-from)

### Function.Invoke

Calls a function with a list of arguments.

```powerquery
Function.Invoke(function as function, args as list) as any
```

**Example:**

```powerquery
Function.Invoke(Text.Upper, {"tea"})
```

Result: `"TEA"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/function-invoke)

### Function.InvokeAfter

Calls a function after a delay. Useful for web services with rate limits.

```powerquery
Function.InvokeAfter(function as function, delay as duration) as any
```

**Example:**

```powerquery
Function.InvokeAfter(() => "Done", #duration(0, 0, 0, 1))
```

Result: `"Done"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/function-invokeafter)

### Function.InvokeWithErrorContext

For Microsoft's internal use only. [Page](https://learn.microsoft.com/en-us/powerquery-m/function-invokewitherrorcontext)

### Function.IsDataSource

True if a function counts as a data source.

```powerquery
Function.IsDataSource(function as function) as logical
```

**Example:**

```powerquery
Function.IsDataSource(Text.Upper)
```

Result: `false`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/function-isdatasource)

### Function.ScalarVector

Makes a one-row function from one that works on whole tables. For batched calls.

```powerquery
Function.ScalarVector(scalarFunctionType as type, vectorFunction as function) as function
```

**Example:**

```powerquery
Function.ScalarVector(type function (x as number) as number, (t) => List.Transform(t[x], each _ * 2))(4)
```

Result: `8`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/function-scalarvector)
