# DAX: query keywords and variables

Where no limits are noted, a function works in calculated columns, calculated tables, measures and visual calculations. Each "Page" link opens the Microsoft page, with examples and full details.

### DEFINE

Starts the part of a query that holds its own measures, variables, tables, columns or functions.

```dax
[DEFINE 
    (
     (COLUMN <table name>[<column name>] = <scalar expression>) |
     (FUNCTION <function name> = ([parameter name]: [parameter type], ...) => <function body>) |
     (MEASURE <table name>[<measure name>] = <scalar expression>) | 
     (TABLE <table name> = <virtual table definition>) | 
     (VAR <var name> = <table or scalar expression>) |
    ) + 
]

(EVALUATE <table expression>) +
```

- [Page](https://learn.microsoft.com/en-us/dax/define-statement-dax)

### EVALUATE

Returns a table from a query. Every DAX query needs one.

```dax
EVALUATE <table>
```

- [Page](https://learn.microsoft.com/en-us/dax/evaluate-statement-dax)

### FUNCTION

Defines a reusable function in a query.

```dax
[DEFINE 
    (
      FUNCTION <function name> = ([<parameter name> [: [<type>] [<subtype>] [<passing mode>]] [= <default expression>], ...]) => <function body>
    ) + 
]

(EVALUATE <table expression>) +
```

- [Page](https://learn.microsoft.com/en-us/dax/function-statement-dax)

### MEASURE

Defines a measure used only in that query.

```dax
[DEFINE 
    (
      MEASURE <table name>[<measure name>] = <scalar expression>
    ) + 
]

(EVALUATE <table expression>) +
```

- [Page](https://learn.microsoft.com/en-us/dax/measure-statement-dax)

### ORDER BY

Sorts a query's results.

```dax
[ORDER BY {<expression> [{ASC | DESC}]}[, …]]
```

- [Page](https://learn.microsoft.com/en-us/dax/orderby-statement-dax)

### START AT

Sets the value where sorted results begin.

```dax
[START AT {<value>|<parameter>} [, …]]
```

- [Page](https://learn.microsoft.com/en-us/dax/startat-statement-dax)

### VAR

Stores a result under a name so you can reuse it. End with RETURN.

```dax
VAR <name> = <expression>
```

- [Page](https://learn.microsoft.com/en-us/dax/var-dax)
