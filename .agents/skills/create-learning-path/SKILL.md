---
name: create-learning-path
description: Plan a study topic under notes/<topic>/ as milestones with practice and checkpoints, and create the first milestone's marimo notebook. Use when starting a topic or when its plan.md is still empty.
license: MIT
---

# Create a learning path

Write every file in Korean.

## Inputs

- `notes/<topic>/CONTEXT.md` and `notes/<topic>/sources.md`
- `notes/<topic>/plan.md`, empty on a new topic

If `notes/<topic>/` does not exist, run `nix run .#new-topic -- <topic>` from
the repository root with a kebab-case name, and tell the user to run
`direnv allow` in the new folder.

## Workflow

1. Ask the user for the target outcome, what they already know, the schedule,
   and the material they want to use. Ask a few questions at a time.
2. Fill `## 목표` and `## 출발점` in `CONTEXT.md` and replace its title with the
   topic name.
3. Write three to six milestones to `plan.md` in the format below. Each
   milestone uses what the previous one taught.
4. Add the chosen material to `sources.md`, one line each.
5. Create only the first milestone folder: copy `assets/notebook.py` to
   `m01-<slug>/<slug>.py` and fill its title cell. `run-learning-retrospective`
   creates each later folder when the milestone before it passes.
6. If the topic needs packages beyond marimo, add them to `shell.nix`: Python
   packages under `python`, everything else under `packages`.
7. Set `status: active` in the frontmatter of `CONTEXT.md`.

## plan.md format

```markdown
# 학습 계획

## m01-<slug>: <제목>

- 목표: 이 마일스톤을 마치면 할 수 있는 것
- 연습: 노트북에서 직접 해 볼 과제
- 체크포인트: 통과 여부를 판단할 수 있는 구체적인 기준
- 노트북: `m01-<slug>/<slug>.py`
```

## Guardrails

- Every milestone has practice in a marimo notebook and a checkpoint that a
  retrospective can mark pass or fail.
- Keep milestones achievable within the stated schedule.
- Prefer a small set of material over a long reading list.
- Write the plan only in `plan.md`. Do not restate it in `CONTEXT.md` or in
  milestone folders.
