## The codex as PDF and EPUB

Some readers want the whole codex in one file: to print it, to read it offline or on an e-reader. The system prepares it in two formats, in `descargas/`, next to the package:

* a **PDF**, `descargas/<key>.pdf`, in A4: with a cover, the contents of parts, chapters and sections, each chapter on a new page, the page number at the foot and bookmarks for parts, chapters and sections to move around it;
* an **EPUB**, `descargas/<key>.epub`, for any e-reader: one chapter after another, with its navigable contents of parts, chapters and sections.

They come out **as they look on the website**: the task «Prepare the PDF and EPUB of the codex» opens each chapter in Chrome and keeps what it would print: with the numbered blocks, the citations, the figures, the tabs unfolded and the saved outputs of the runnable blocks, without the buttons. The formulas go as SVG (they show in any reader) and the links between chapters lead to the place within the same file. What only lives in the page —running the code, the assistant, the map, the widgets with sliders— is not there; the copy's cover says so and leads to the website. So that they do not weigh more than they should, large images are reduced to what a printed page needs (1400 pixels wide) and recompressed; the interactive figures of the blocks go as images; and an animation, as its first frame.

You ask for them on the Settings page of the panel, «PDF and EPUB of the codex» (`edicion` in `[web]` of `libro.toml`: `["pdf", "epub"]`, one of the two or neither). With that, the codex's front page offers them in «Resources», and the panel's «PDF and EPUB» piece warns when a chapter is newer than they are. There is no need to redo them by hand: preparing the publication redoes them when they are out of date. They need Node and Chrome, like the map's anchors, and a connection: if these are missing, the codex is published without them, with a warning.

For **a single chapter** nothing is needed: at the foot of each chapter, «Print» prints it, or saves it as PDF, with the print style of the pages.

