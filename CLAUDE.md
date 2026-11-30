# CLAUDE.md

Papers written by Tasso Evangelista, as Typst sources with their generated PDFs.

## Layout

- `educampo/`: academic works for the Licenciatura em Educação do Campo at UFRGS, in Brazilian Portuguese. They follow the ABNT conventions in [educampo/ABNT.md](educampo/ABNT.md); each document's own decisions and open points live in a `README.md` next to it.
- `pessoal/`: personal papers.
- `fonts/`: fonts bundled for Typst, each with its license. `mise` points `TYPST_FONT_PATHS` here.

## Building

- Typst, Poppler (`pdfinfo`, `pdftoppm`, `pdftotext`) and yt-dlp are pinned through `mise` (`mise.toml`); `mise install` fetches them. Run them as `mise exec -- <tool> …`, since the bare shims may not resolve.
- `mise run pdf` rebuilds every PDF under the current folder; `mise run pdf <file.typ>…` rebuilds only the given sources (paths relative to the current folder). Always build through this task rather than calling `typst compile` directly.
- Sources whose name starts with `_` (`_coleta.typ`) are modules, only imported by other sources: `mise run pdf` and the pre-commit hook skip them, and they have no PDF.
- `mise run watch <file.typ>…` recompiles the given sources on every change, for drafting.
- A source that differs from HEAD gets its modification time as the PDF's creation timestamp. An unchanged source reuses the date stored in its committed PDF, so rebuilding it gives a byte-identical PDF, even after checkouts or rebases.
- Generated PDFs are committed together with their source. The pre-commit hook in `.githooks/` does this: it rebuilds the PDF of every source whose folder has staged changes and stages it, and refuses the commit if that folder also has unstaged changes. It is enabled per clone with `git config core.hooksPath .githooks`.

## Verifying changes

- Compile without warnings, and check that the page count changed only when expected (`mise exec -- pdfinfo …`).
- Look at the pages that changed: render them with `mise exec -- pdftoppm …` and inspect the images. Use `mise exec -- pdftotext …` to check text, numbering and cross-references.

## Checking sources

- Check factual claims (dates, names, figures, historical and technical statements) against a source before writing or keeping them, whether the authors wrote them or you did. Prefer primary sources and reference works; don't rely on memory.
- Check each reference entry against the work itself or a library catalog: authors, title, editor, edition, volume, place, publisher, year, pages, URL. Don't invent or complete missing data by guessing; mark it as unverified instead.
- Make sure a cited work actually says what the text attributes to it. If only the abstract or a summary was read, say so.
- When a claim has no source or a source contradicts the text, don't rewrite it on your own: report it to the user and record it among the document's open points, noting what was checked, where, and what was not.

## Conventions

- Commit messages: `new(scope): …` for a new paper, otherwise `fix`, `chore` or `refactor`, with the top-level folder as scope.
- Write commit messages in English, whatever the document's language. Names and titles keep their original spelling (e.g. course names, quoted headings).
- Don't add a `Co-Authored-By` trailer or any other attribution to Claude in commit messages.
- Write Typst comments in the document's language (pt-BR in `educampo/`).
- Don't change the authors' wording on your own. Point out typos and inconsistencies, and let the user decide; some apparent mistakes are deliberate (e.g. "matarias" is a valid word).

## Typst pitfalls met here

- A line starting with a number and a period, like `2018. Disponível…`, becomes a numbered list item. Escape it: `2018\.`.
- A custom `show heading` or `show figure` rule replaces the default block, so `set block(above: …)` no longer applies. Return `block(above: …, below: …, …)` from the rule itself.
- `v()` or a set rule placed right after a text line, without a blank line between them, falls inside the paragraph and is ignored or applies mid-paragraph.
- With `lang: "pt"`, Typst repeats a hyphen at the start of the next line when a line breaks at it, which would alter URLs. Links are set to `lang: "en"` to avoid it.
