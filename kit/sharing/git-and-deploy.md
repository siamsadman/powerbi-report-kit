# Git and deployment

For workspaces, sharing, apps and deployment pipelines, see [publishing.md](publishing.md).

## Git

- PBIP is plain text, so Git can track and compare it. Saving in Desktop changes the files on disk.
- Keep Desktop's `.gitignore` (it skips `localSettings.json` and `cache.abf`) and turn on `autocrlf`.
- A Fabric workspace connected to Git has no `.pbip` files. Open `definition.pbir` instead.

## Ways to publish

| Method | Sends data? | Notes |
| --- | --- | --- |
| **Publish** in Desktop | Yes, the local data cache too | Builds a temporary PBIX |
| Fabric Git integration | Definitions only | Syncs a workspace with a branch |
| Fabric REST APIs | Definitions only | Report must use `byConnection` |
| `fabric-cicd` (Python) | Definitions; cache optional | Works out the order: model, then report |

## fabric-cicd in short

- Needs Python 3.9 to 3.12 and the Contributor role on a Fabric workspace: `pip install fabric-cicd`.
- A short script creates `FabricWorkspace(...)` with the workspace, environment, folder and `item_type_in_scope=["SemanticModel", "Report"]`, then calls `publish_all_items(...)`.
- `parameter.yml` swaps values such as workspace IDs per environment (`find_replace`).

`deploy.py`, shortened from Learn. It opens a browser to sign in. **Not run here:**

```python
from azure.identity import InteractiveBrowserCredential
from fabric_cicd import FabricWorkspace, publish_all_items

workspace = FabricWorkspace(
    workspace_name="Sales Dev",
    environment="dev",
    repository_directory=".",
    item_type_in_scope=["SemanticModel", "Report"],
    token_credential=InteractiveBrowserCredential(),
)
publish_all_items(workspace)
```

`parameter.yml`, in the project's top folder:

```yaml
find_replace:
  - find_value: "dev-server"
    replace_value:
      dev: "dev-server"
      prod: "prod-server"
```

- After the first deployment, set the data source credentials by hand in the Fabric portal.

## Quality checks

Learn's Azure DevOps example runs Tabular Editor's Best Practice Analyzer on models and PBI Inspector on reports for each pull request. Both are community tools that Microsoft doesn't support.

## Known gaps

The Fabric REST API can't read or set row-level security members or incremental refresh partitions.

## Sources (read 2026-12-13)

- [Git integration](https://learn.microsoft.com/en-us/power-bi/developer/projects/projects-git)
- [Azure DevOps](https://learn.microsoft.com/en-us/power-bi/developer/projects/projects-azdo)
- [Build pipelines](https://learn.microsoft.com/en-us/power-bi/developer/projects/projects-build-pipelines)
- [Deploy with fabric-cicd](https://learn.microsoft.com/en-us/power-bi/developer/projects/projects-deploy-fabric-cicd)
- [Projects overview](https://learn.microsoft.com/en-us/power-bi/developer/projects/projects-overview)
