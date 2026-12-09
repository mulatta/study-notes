---
name: run-learning-retrospective
description: Close the current milestone of a study topic under notes/<topic>/ by writing its retro.md, adjust the remaining plan, and create the next milestone folder. Use when the user finishes a milestone or wants to review progress.
license: MIT
disable-model-invocation: true
---

# Run a learning retrospective

Write every file in Korean.

## Inputs

- `notes/<topic>/plan.md`
- The current milestone: the first `mNN-*/` folder whose `retro.md` is missing
  or starts with `fail`
- The notebooks in that folder and the previous milestone's `retro.md`

## Workflow

1. Read the current milestone's entry in `plan.md` and its notebooks.
2. Ask the user how the practice went and where they got stuck.
3. Judge the checkpoint from `plan.md` against the notebooks and the answers.
4. Write `retro.md` in the milestone folder from `assets/retro.md`. Its first
   line is `pass` or `fail: <reason>`.
5. Edit the milestones after this one in `plan.md`. Add practice for concepts
   that stayed weak, and move later what the user can postpone. Do not edit
   closed milestones.
6. On `pass`, create the next milestone folder with a notebook copied from
   `../create-learning-path/assets/notebook.py`. If no milestone is left, set
   `status: done` in `CONTEXT.md`.
7. On `fail`, keep the milestone open and add the practice it still needs to
   its entry in `plan.md`.

## Guardrails

- The first line of `retro.md` is the only status record. Do not copy it
  elsewhere.
- Judge the checkpoint from the notebook contents. Use the user's answers to
  fill gaps, not as the verdict.
