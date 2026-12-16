# Resume

- `base/resume.tex`: the general resume
- `applications/<company>/resume.tex`: one tailored copy per company
- `output/`: built PDFs (ignored by git)

## Build

```bash
./build.sh google
```

Use `base` for the general resume or `all` for everything.

## Add an application

```bash
mkdir applications/acme && cp base/resume.tex applications/acme/resume.tex
```

The PDF is named `Aman_Kumar_<folder>.pdf`. Add a line to `build.sh` for a different name.

See [ARCHITECTURE.md](ARCHITECTURE.md) for the layout and rules.
