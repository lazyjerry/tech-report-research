[繁體中文](README.md) | [English](README_EN.md) | [简体中文](README_CN.md) | [日本語](README_JP.md) | 한국어

# tech-report-research

이 프로젝트는 「科技服務資訊週記」의 skill, 규격, 템플릿을 관리하여 조사 흐름을 반복해서 실행할 수 있게 하고, 번체 중국어와 대만식 표현으로 작성된 기술 보고서를 안정적으로 산출하기 위해 사용합니다.

이 repo 에는 조사 흐름에 필요한 핵심 스크립트, 템플릿, 참고 문서가 포함되어 있어 원칙적으로 독립적으로 동작합니다.

## 프로젝트 용도

- 기술 주간 보고의 조사 흐름을 정의합니다
- 보고서 구조, 분류, 인용 규칙을 고정합니다
- 바로 사용할 수 있는 보고서 템플릿을 제공합니다
- 이 repo 의 조사 작업 산출물 형식을 통일합니다

## 현재 구성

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

## 파일 설명

- `SKILL.md`: 이 skill 을 언제 사용할지, 이 repo 의 조사 흐름을 어떻게 시작할지, 조사 작업의 전달 흐름을 어떻게 관리할지 정의합니다.
- `assets/`: 작업 초기화에 필요한 prompt, task_plan, notes, source, knowledge 템플릿과 정식 보고서 템플릿을 포함합니다.
- `scripts/`: 작업 디렉터리를 초기화하고 작업 완전성을 검증하는 로컬 스크립트입니다.
- `references/`: 정식 규격, 디렉터리 구조, 실행 규칙, 지식 베이스 규범을 담고 있습니다.

## 사용 방법

1. 이 프로젝트를 「科技服務資訊週記」 작업의 규격 기준으로 사용합니다.
2. `sh scripts/init-session.sh . weekly-tech-report` 를 실행하여 해당 작업 디렉터리와 작업 파일을 만듭니다.
3. `references/report-spec.md` 에 따라 최근 15 일의 기술 정보 출처를 수집합니다.
4. 먼저 후보 자료를 `source.md` 에 정리한 뒤 템플릿에 맞춰 `report.md` 를 완성합니다.
5. 필요하면 검증 스크립트를 실행하여 작업 파일이 수정되었고 완전한지 확인합니다.
6. 최종 산출물을 `tech/{指定日期}/` 로 복사합니다.

## 예상 산출물

조사 흐름이 끝나면 보통 다음 두 종류의 파일이 생성됩니다.

- 중간 작업 파일: `docs/tech-report-research/[任務名稱]-[流水號]/` 아래의 `prompt.md`, `task_plan.md`, `notes.md`, `source.md`, `report.md`
- 최종 산출물: `tech/{指定日期}/` 아래의 주간 보고, 출처 정리, 계획, 메모, 참고 자료

## 작성 원칙

- 내용은 반드시 번체 중국어와 대만식 표현을 사용해야 합니다
- 최근 15 일 이내이며 날짜를 검증할 수 있는 출처만 사용합니다
- 보고서는 규격에 정의된 필수 분류를 최소한 포함해야 합니다
- 본문 인용 번호는 참고 자료 표의 번호와 일치해야 합니다

## 유지보수 권장 사항

- 보고서 구조를 조정할 때는 `assets/weekly-report-template.md` 를 우선 업데이트합니다
- 조사 규칙이 바뀌면 `references/report-spec.md` 를 업데이트합니다
- 워크플로가 바뀌면 `SKILL.md` 와 `scripts/` 를 업데이트합니다

## 독립 동작 범위

현재 이 repo 에는 다음이 포함되어 있습니다.

- 작업 초기화 스크립트
- 작업 파일 검증 스크립트
- 조사 계획, 메모, 출처 정리, 지식 베이스 템플릿
- 기술 주간 보고 템플릿과 정식 규격

따라서 이 repo 안에서 `sh scripts/init-session.sh . weekly-tech-report` 를 실행하기만 하면 완전한 조사 작업 골격을 만들 수 있습니다.