# Publishing, sharing and deployment pipelines

What happens after a report leaves Desktop. Everything here comes from Microsoft Learn. **Nothing was tested**, because it needs a Power BI account. For Git and scripts, see [git-and-deploy.md](git-and-deploy.md). For refresh and gateways, see [data-and-refresh.md](../data-and-model/data-and-refresh.md#refreshing-a-published-report).

## First publish

1. Make a workspace for the report. Avoid **My workspace** for anything others will use.
2. In Desktop, choose **Publish** and pick the workspace.
3. Enter the sign-in details for each data source, and connect a gateway if needed.
4. Set a refresh schedule and run it once.
5. If the model has roles, [add people to them](security.md#after-publishing-from-learn-not-tested).
6. Share it, best through an app.

## Workspace roles

| Can do | Viewer | Contributor | Member | Admin |
| --- | --- | --- | --- | --- |
| Open and use reports | Yes | Yes | Yes | Yes |
| Create, edit, delete and publish content | | Yes | Yes | Yes |
| Publish an app, add people with lower roles | | | Yes | Yes |
| Change anyone's role, delete the workspace | | | | Yes |
| Limited by [security roles](security.md) | **Yes** | No | No | No |

Give each person the lowest role that works. Use groups rather than single people.

## Ways to share

| Way | Best for |
| --- | --- |
| **App** | Many readers. A tidy package with its own menu, and up to 25 audiences that each see different content |
| **Share** a report | A few people |
| **Workspace access** | The people who build it |
| **Publish to web** | Truly public data only. Anyone on the internet can see it |

- Hiding something from an app audience isn't security. If hidden content is allowed, anyone with the link can open it.
- Readers need a Pro or Premium Per User licence, unless the workspace is on Premium or Fabric F64 and up.
- After changing a report, update the app too.

## Deployment pipelines

A pipeline copies content between workspaces: usually **Development > Test > Production**.

**You need:** workspaces on a Fabric or Premium capacity, admin rights on the pipeline, and Contributor or higher in both workspaces.

1. Create the pipeline. It can have 2 to 10 stages, and **the number and names can't be changed later**.
2. Assign the development workspace to the first stage.
3. Deploy to the next stage. Power BI makes that workspace if there isn't one.
4. In the new stage, set sign-in details, gateway, refresh schedule and role members.
5. Add rules so each stage uses its own data.
6. Refresh the model. Data isn't copied.

| Copied | Not copied |
| --- | --- |
| Reports, pages, visuals | Data |
| Tables, measures, relationships, roles | Role members |
| Data sources and parameters, unless a rule changes them | Sign-in details, gateway link, refresh schedule |
| Incremental refresh policy | Permissions, app content and settings |

### Rules: a different source per stage

- The simplest way is a [parameter](../data-and-model/data-and-refresh.md#put-the-location-in-a-parameter) for the server or folder, with a **parameter rule** in Test and Production.
- A **data source rule** also works, for common sources such as SQL Server, and only to another source of the same kind.
- Rules can't be set in Development, and only the item's owner can set them.
- A rule takes effect at the next deployment, not straight away.
- Use one or the other. Data source rules don't work on sources that already use parameters.

### What goes wrong

| Problem | Why |
| --- | --- |
| A report won't deploy | Its model isn't in the next stage. Deploy both together |
| The deployment fails after a change | A rule points to a source or parameter that was renamed or removed |
| A table with incremental refresh blocks it | The table or one of its columns was renamed, or the policy was removed |
| More than 300 items | That's the limit for one deployment |

## Pipelines or Git?

| | Deployment pipelines | Git with `fabric-cicd` |
| --- | --- | --- |
| How | Buttons in the browser | Text files and a script |
| History and review | Compare stages | Full history and pull requests |
| Fits PBIP | Works, after publishing | Best fit |

They can be combined: Git for the development workspace, then a pipeline to Test and Production.

## Sources (read 2026-12-13)

- [Deployment pipelines](https://learn.microsoft.com/en-us/fabric/cicd/deployment-pipelines/intro-to-deployment-pipelines), [the process](https://learn.microsoft.com/en-us/fabric/cicd/deployment-pipelines/understand-the-deployment-process), [getting started](https://learn.microsoft.com/en-us/fabric/cicd/deployment-pipelines/get-started-with-deployment-pipelines), [rules](https://learn.microsoft.com/en-us/fabric/cicd/deployment-pipelines/create-rules)
- [Workspace roles](https://learn.microsoft.com/en-us/power-bi/collaborate-share/service-roles-new-workspaces)
- [Publish an app](https://learn.microsoft.com/en-us/power-bi/collaborate-share/service-create-distribute-apps)
