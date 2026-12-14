# `ganttChart`

Preview visual. The report tool doesn't know it, so `validate` warns `PBIR_VISUAL_TYPE_UNKNOWN`. Ignore that here. The field names were copied from a file saved by Desktop, and the JSON below was written by hand and drew correctly (**Tested**).

## Fields (keys under `query.queryState`)

| Key | Name in Desktop | Accepts | Required | Purpose |
| --- | --- | --- | --- | --- |
| `Task` | Task or milestone | Column | **Yes** | One row per task |
| `Category` | Category | Column | No | Groups, up to three |
| `StartDate` | Start | Measure | No | Start of the bar |
| `EndDate` | End | Measure | No | End of the bar. Blank draws a milestone |
| `Progress` | Progress | Measure | No | Share done, 0 to 1 |
| `Columns` | Columns | Column or measure | No | Extra columns beside the tasks |

There is also a **Tooltips** well. Its key wasn't checked.

**Don't put date columns in `StartDate` and `EndDate`.** The test drew a list of dates and no bars.

## Measures

```dax
Task Start = MIN(Tasks[Start])

-- Blank for a one-day task, so it shows as a milestone
Task End = IF(MIN(Tasks[Start]) <> MAX(Tasks[Finish]), MAX(Tasks[Finish]))

Task Progress = AVERAGE(Tasks[Done])
```

## Example

The `visual` part of `visual.json`:

```json
{
  "visualType": "ganttChart",
  "query": {
    "queryState": {
      "Task": {
        "projections": [
          {
            "field": { "Column": { "Expression": { "SourceRef": { "Entity": "Tasks" } }, "Property": "Task" } },
            "queryRef": "Tasks.Task",
            "nativeQueryRef": "Task"
          }
        ]
      },
      "Category": {
        "projections": [
          {
            "field": { "Column": { "Expression": { "SourceRef": { "Entity": "Tasks" } }, "Property": "Phase" } },
            "queryRef": "Tasks.Phase",
            "nativeQueryRef": "Phase"
          }
        ]
      },
      "StartDate": {
        "projections": [
          {
            "field": { "Measure": { "Expression": { "SourceRef": { "Entity": "Tasks" } }, "Property": "Task Start" } },
            "queryRef": "Tasks.Task Start",
            "nativeQueryRef": "Task Start"
          }
        ]
      },
      "EndDate": {
        "projections": [
          {
            "field": { "Measure": { "Expression": { "SourceRef": { "Entity": "Tasks" } }, "Property": "Task End" } },
            "queryRef": "Tasks.Task End",
            "nativeQueryRef": "Task End"
          }
        ]
      },
      "Progress": {
        "projections": [
          {
            "field": { "Measure": { "Expression": { "SourceRef": { "Entity": "Tasks" } }, "Property": "Task Progress" } },
            "queryRef": "Tasks.Task Progress",
            "nativeQueryRef": "Task Progress"
          }
        ]
      },
      "Columns": {
        "projections": [
          {
            "field": { "Measure": { "Expression": { "SourceRef": { "Entity": "Tasks" } }, "Property": "Task Progress" } },
            "queryRef": "Tasks.Task Progress",
            "nativeQueryRef": "Task Progress"
          }
        ]
      }
    }
  }
}
```

## Formatting

Every setting name is in [themes/visual-settings.md](../themes/visual-settings.md#ganttchart).

## Sources (read 2026-12-13)

[Gantt](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-gantt) · [Create a Gantt](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-gantt-create)
