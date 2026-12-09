# study-notes

This repository holds study notes. Each topic is a folder `notes/<topic>/`,
and the user studies it in marimo notebooks. Notes, `CONTEXT.md` and notebooks
are in Korean.

## Paths

| Path                        | Contents                                            |
| --------------------------- | --------------------------------------------------- |
| `notes/<topic>/CONTEXT.md`  | Entry file of a topic: status, goal, starting point |
| `notes/<topic>/plan.md`     | Milestones of a topic                               |
| `notes/<topic>/mNN-<slug>/` | One milestone: marimo notebooks and `retro.md`      |
| `templates/note/`           | Files that `nix flake init` copies into a new topic |
| `devshell.nix`              | Shared shell with marimo and common tools           |
| `packages/`, `overlays/`    | Nix packages that nixpkgs lacks                     |
| `.agents/skills/`           | Skills for planning a topic and writing notebooks   |

## Tasks

- To start a topic, run
  `mkdir notes/<topic> && cd notes/<topic> && nix flake init -t ../..#note`,
  then use the `create-learning-path` skill.
- To continue a topic, read its `CONTEXT.md` first.
- To add a package to a topic, edit `notes/<topic>/shell.nix`. Do not edit
  `devshell.nix` for one topic.

## Notebooks

These rules override the bundled marimo skills.

- Run `marimo` and `python` from the topic's shell. Do not use `uv`, `uvx`,
  or `marimo edit --sandbox`.
- Do not add a PEP 723 `# /// script` header. A notebook's dependencies go in
  `notes/<topic>/shell.nix`. After editing it, reload direnv and restart the
  notebook.
- Do not install packages from a notebook, with `ctx.packages.add()` or pip.
  The topic's Python is a read-only nix environment.
- Put a notebook in `notes/<topic>/mNN-<slug>/`.
- The learner writes the practice cells. When pairing on a running notebook,
  explain and give hints, and edit or run those cells only when the user asks.

## Skills the user starts

These skills are hidden from you. When a task fits one, tell the user to run
it (`/<name>` in Claude Code, `$<name>` in Codex). Do not open its files and
follow them yourself.

| Skill                        | When to suggest it                                                  |
| ---------------------------- | ------------------------------------------------------------------- |
| `run-learning-retrospective` | The user finished a milestone. Do not close a milestone without it. |
| `implement-paper`            | The user wants to study a paper by building it as a notebook.       |
| `jupyter-to-marimo`          | The user wants to bring a Jupyter `.ipynb` into a topic.            |
| `anywidget-generator`        | marimo-learn's widgets cannot show what an exercise needs.          |

## Status

- The `status:` line in a topic's `CONTEXT.md` is the status of that topic.
- A milestone is closed when the first line of its `retro.md` is `pass`.
