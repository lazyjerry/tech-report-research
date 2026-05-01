[繁體中文](README.md) | English | [简体中文](README_CN.md) | [日本語](README_JP.md) | [한국어](README_KR.md)

# tech-report-research

This project maintains the skill, specifications, and templates for the "Weekly Tech Service Report" workflow, so the research process can be repeated consistently and produce technology reports written in Traditional Chinese with Taiwan-specific wording.

This repo already includes the core scripts, templates, and reference documents required by the research workflow, so it can operate independently in normal use.

## Purpose

- Define the research workflow for the weekly tech report
- Standardize report structure, categories, and citation rules
- Provide reusable report templates
- Standardize the deliverable format for research tasks in this repo

## Current Contents

```text
.
├── SKILL.md
├── assets/
│   ├── weekly-report-template.md
│   ├── prompt.md
│   ├── task_plan.md
│   ├── notes.md
│   ├── source.md
│   ├── knowledge-index.md
│   └── knowledge.md
├── scripts/
│   ├── init-session.sh
│   ├── validate-task-files.sh
│   └── validate-task-completion.sh
└── references/
    ├── report-spec.md
    ├── file-structure.md
    ├── rules.md
    └── knowledge-base.md
```

## File Overview

- `SKILL.md`: Defines when to use this skill, how to start the repo's research workflow, and how research tasks are delivered.
- `assets/`: Contains the prompt, task_plan, notes, source, and knowledge templates used during task initialization, plus the final report template.
- `scripts/`: Local scripts for initializing task folders and validating task completeness.
- `references/`: Formal specifications, directory structure, execution rules, and knowledge base conventions.

## Usage

1. Use this project as the specification source for the "Weekly Tech Service Report" task.
2. Run `sh scripts/init-session.sh . weekly-tech-report` to create the corresponding task folder and working files.
3. Collect technology news sources from the last 15 days according to `references/report-spec.md`.
4. Organize candidate sources in `source.md`, then complete `report.md` from the template.
5. Run the validation scripts when needed to confirm the task files have been edited and are complete.
6. Copy the final output to `tech/{指定日期}/`.

## Expected Outputs

After the research workflow is complete, two categories of files are usually produced:

- Working files: `docs/tech-report-research/[task-name]-[sequence]/prompt.md`, `task_plan.md`, `notes.md`, `source.md`, and `report.md`
- Final deliverables: the weekly report, source summary, plan, notes, and references under `tech/{指定日期}/`

## Writing Rules

- Content must use Traditional Chinese and Taiwan-specific wording
- Only sources from the last 15 days with verifiable dates may be used
- The report must cover at least the required categories defined in the specification
- Inline citation numbers must match the numbering in the references table

## Maintenance Notes

- If the report structure changes, update `assets/weekly-report-template.md` first
- If the research rules change, update `references/report-spec.md`
- If the workflow changes, update `SKILL.md` and `scripts/`

## Standalone Scope

This repo currently includes:

- Task initialization scripts
- Task validation scripts
- Templates for research plans, notes, source summaries, and the knowledge base
- The weekly tech report template and the formal specification

Running `sh scripts/init-session.sh . weekly-tech-report` inside this repo is enough to create a complete research task skeleton.