# Graph Report - Auto-Clicker-Pro  (2026-12-29)

## Corpus Check
- 17 files · ~3,707 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 4 file(s) not represented in the graph (top: (none) 4)

## Summary
- 145 nodes · 208 edges · 12 communities (7 shown, 5 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 16 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `1ad6c1ee`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Application Interface
- Click and Macro Engine
- steps
- Input Engine Tests
- App Guide and Safety
- Build Configuration
- Input Event Listeners
- Project instructions
- permissions.py
- Roadmap
- quick.sh

## God Nodes (most connected - your core abstractions)
1. `EngineTests` - 8 edges
2. `accessibility_trusted()` - 7 edges
3. `AutoClicker Pro desktop app` - 7 edges
4. `steps` - 6 edges
5. `Roadmap` - 6 edges
6. `PermissionTests` - 5 edges
7. `click_loop()` - 5 edges
8. `macro_replay()` - 5 edges
9. `_refresh_status()` - 5 edges
10. `start_clicking()` - 5 edges

## Surprising Connections (you probably didn't know these)
- `click_loop()` --calls--> `click_loop()`  [EXTRACTED]
  autoclicker/app.py → autoclicker/engine.py
- `macro_replay()` --calls--> `macro_replay()`  [EXTRACTED]
  autoclicker/app.py → autoclicker/engine.py
- `Mouse and keyboard macro recording and replay` --conceptually_related_to--> `pynput keyboard and mouse input dependency`  [INFERRED]
  README.md → requirements.txt
- `Mouse click automation` --conceptually_related_to--> `PyAutoGUI input automation dependency`  [INFERRED]
  README.md → requirements.txt

## Import Cycles
- None detected.

## Communities (12 total, 5 thin omitted)

### Community 0 - "Application Interface"
Cohesion: 0.13
Nodes (16): add_current_pos(), clear_points(), click_loop(), macro_replay(), on_close(), on_press(), _refresh_points(), _refresh_status() (+8 more)

### Community 1 - "Click and Macro Engine"
Cohesion: 0.17
Nodes (4): click_loop(), do_click(), macro_replay(), AppState

### Community 2 - "steps"
Cohesion: 0.11
Nodes (17): PYTHON, jobs, test, python-version, name, on, env, name (+9 more)

### Community 4 - "App Guide and Safety"
Cohesion: 0.17
Nodes (11): AutoClicker Pro desktop app, Top-left pointer emergency failsafe, Engine tests use fake input devices, Locally saved application settings, Mouse and keyboard macro recording and replay, Mouse click automation, Python package requirements, CustomTkinter UI dependency (+3 more)

### Community 6 - "Input Event Listeners"
Cohesion: 0.28
Nodes (8): hk_row(), listen(), on_change(), on_kp(), start_cap(), _key_str(), _start_recording(), on_kp()

### Community 9 - "permissions.py"
Cohesion: 0.14
Nodes (4): accessibility_trusted(), open_accessibility_settings(), FakeLib, PermissionTests

### Community 10 - "Roadmap"
Cohesion: 0.29
Nodes (6): Direction, Later, Next, Not planned, Now, Roadmap

## Knowledge Gaps
- **5 isolated node(s):** `Top-left pointer emergency failsafe`, `Engine tests use fake input devices`, `Locally saved application settings`, `CustomTkinter UI dependency`, `Pillow image library dependency`
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 60 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **5 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `accessibility_trusted()` connect `permissions.py` to `Application Interface`?**
  _High betweenness centrality (0.059) - this node is a cross-community bridge._
- **What connects `Top-left pointer emergency failsafe`, `Engine tests use fake input devices`, `Locally saved application settings` to the rest of the system?**
  _5 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Application Interface` be split into smaller, more focused modules?**
  _Cohesion score 0.1282051282051282 - nodes in this community are weakly interconnected._
- **Why does `hk_row()` connect `Input Event Listeners` to `Application Interface`?**
  _High betweenness centrality (0.032) - this node is a cross-community bridge._
- **Should `steps` be split into smaller, more focused modules?**
  _Cohesion score 0.1111111111111111 - nodes in this community are weakly interconnected._
- **Should `permissions.py` be split into smaller, more focused modules?**
  _Cohesion score 0.1368421052631579 - nodes in this community are weakly interconnected._