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
| `.agents/skills/`           | Skills that plan and review a topic                 |

## Tasks

- To start a topic, run
  `mkdir notes/<topic> && cd notes/<topic> && nix flake init -t ../..#note`,
  then use the `create-learning-path` skill.
- To continue a topic, read its `CONTEXT.md` first.
- The user runs the `run-learning-retrospective` skill to finish a milestone.
  Do not close a milestone without it.
- To add a package to a topic, edit `notes/<topic>/shell.nix`. Do not edit
  `devshell.nix` for one topic.

## Status

- The `status:` line in a topic's `CONTEXT.md` is the status of that topic.
- A milestone is closed when the first line of its `retro.md` is `pass`.
