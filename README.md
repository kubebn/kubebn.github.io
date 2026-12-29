# kubebn.github.io

My CV (<https://kubebn.github.io>) and blog (<https://kubebn.github.io/blog/>). Pushing to `main` publishes both.

```sh
mise install
mise run build   # writes the CV, both PDFs and the blog to _site/
mise run blog    # previews the blog with drafts at localhost:1313/blog/

mise exec -- hugo new content my-post.md --source blog   # starts a post
```

Needs Chrome and poppler (`brew install poppler`). The build fails if a PDF is not exactly two pages.

| Path | What it is |
|---|---|
| `cv.md` | CV text |
| `site/` | CV template, styles, fonts and the photo for the UAE version |
| `blog/` | Hugo blog, posts go in `blog/content/` |
| `build.sh` | Builds everything |
