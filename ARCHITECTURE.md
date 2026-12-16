# Resume repo architecture

## Layout

`[T]` tracked in git, `[I]` ignored.

```
resume/
├── README.md                    [T]  how to build and add an application
├── ARCHITECTURE.md              [T]  this file
├── .gitignore                   [T]
├── build.sh                     [T]  builds any resume
├── base/
│   └── resume.tex               [T]
├── applications/                     one folder per target company
│   ├── abnormal-ai/resume.tex   [T]
│   ├── apple/resume.tex         [T]
│   ├── cultfit/resume.tex       [T]
│   ├── gitlab/resume.tex        [T]
│   ├── google/resume.tex        [T]
│   ├── microsoft/resume.tex     [T]
│   ├── myntra/resume.tex        [T]
│   ├── nutanix/resume.tex       [T]
│   ├── rubrik/resume.tex        [T]
│   └── stripe/resume.tex        [T]
├── output/                      [I]  final PDFs only
│   ├── Aman_Kumar_SDE.pdf
│   ├── Aman_Kumar_<Company>.pdf
│   └── main.pdf                      build of base/resume.tex
├── private/                     [I]  personal reference material
│   └── linkedIn.txt
├── .build/                      [I]  all LaTeX leftovers
│   └── <company>/*.{aux,fdb_latexmk,fls,log,synctex.gz}
└── .vscode/                     [I]  local editor config
    ├── settings.json
    └── tasks.json
```

## How it works

```mermaid
flowchart LR
    B[base/resume.tex] -- copy and tailor --> A[applications/company/resume.tex]
    A -- latexmk --> P[output/Aman_Kumar_Company.pdf]
    A -- latexmk --> X[.build/company/]
```

Build from the repo root:

```bash
./build.sh google
```

## Rules

1. One company, one folder. No new files in the root.
2. All applications live on one branch. A branch per company hides the other versions.
3. Source is tracked. Anything generated or personal is ignored.

## Possible later step

The 11 sources each carry a full copy of the LaTeX setup. It could move to `common/preamble.tex`.
Only 4 of the 11 setups are identical today (`base`, `google`, `microsoft`, `myntra`), so the other 7
would need their differences kept as overrides and their page fit rechecked.
