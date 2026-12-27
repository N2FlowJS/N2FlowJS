# N2FlowJS Workspace

Unified workspace for the **N2FlowJS** organization repositories, organized as Git submodules (matching the `an5` workspace layout).

## Submodules

| Path | Repository | Description |
| :--- | :--- | :--- |
| [`nbase/`](nbase) | [N2FlowJS/nbase](https://github.com/N2FlowJS/nbase) | Pure C11/C++17 vector, graph & BM25 full-text engine, REST daemon, MCP server, SDKs, and Studios |
| [`nflow/`](nflow) | [N2FlowJS/nflow](https://github.com/N2FlowJS/nflow) | Pure C11 AI Gateway, semantic cache (powered by `nbase`), eval control plane, MCP server, and Studios |
| [`brand/`](brand) | [N2FlowJS/brand](https://github.com/N2FlowJS/brand) | Shared brand assets, logos, icons, and design tokens |
| [`.github/`](.github) | [N2FlowJS/.github](https://github.com/N2FlowJS/.github) | Organization profile and default GitHub community files |

## Quick Start

```bash
# Clone with all submodules
git clone --recurse-submodules https://github.com/N2FlowJS/N2FlowJS.git

# Or pull latest main across all submodules
make update

# Check status across workspace and submodules
make status

# Build & test C11 engines (uses /tmp to stay safe on noexec mounts)
make test-nbase
make test-nflow
```
