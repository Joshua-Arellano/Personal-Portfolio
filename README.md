# josh-a.dev

My portfolio: one page plus a small blog, in plain HTML, CSS and JavaScript.
No framework, no bundler, no build step.

```
index.html      the single page — home, about, skills, projects, résumé, blog, contact
styles.css      design tokens (22 themes), layout, components, responsive + print rules
app.js          themes, scroll-spy, project filtering, github block, terminal, keybinds
resume.pdf      the résumé I actually send — one US Letter page, selectable text
resume.ms       the groff source that typesets resume.pdf
blog/           one HTML file per post, plus _template.html to start the next one
headshot.jpg    the portrait index.html loads
```

## Running it

There is nothing to install. Opening `index.html` straight from disk works, and
serving it over HTTP behaves identically.

A few keys do things: `1`–`7` jump between sections, `T` cycles the theme, `S`
switches the JavaScript-powered extras off and on, `~` opens the terminal, and
`?` brings up the shortcut sheet.

## The featured demo

The API Issue Tracker card on `index.html` advertises a live demo account. The
database behind it is seeded with 240 issues, 15 accounts covering every role
and two no-role users, 706 comments, 351 test cases, 246 time logs and 18
discussions. The card names the login; the live site is
<https://exploitibur.tech>. The seed script lives in the issue-tracker repo.

## The résumé

`resume.pdf` is typeset from `resume.ms` with groff, so the PDF and the résumé
panel on the page are two renderings of the same content:

```sh
groff -ms -Tpdf -P-pletter resume.ms > resume.pdf
```

The panel is what visitors read; the PDF is the artifact that goes out with job
applications.

## The blog

Every post is one file in `blog/`, and `blog/_template.html` collects the handful
of things worth changing before writing a new one. Posts get linked from the Blog
panel in `index.html`, and the table of contents is generated from the `id` on
each `<h2>`/`<h3>`, so those have to be there.

## Deploying

The site is self-hosted — nginx on a home server, put on josh-a.dev through a
Cloudflare Tunnel. Pushing to `main` is the whole deploy: the server pulls its
checkout forward on a five-minute timer, so a push is live shortly after it
lands.

That deploy has to be a pull rather than a push, because the server cannot be
reached from the internet. The tunnel only carries HTTP, so a CI runner has no
way to open an SSH connection to it. Running `/opt/portfolio/deploy.sh` on the
server does the same thing on demand.

Cloudflare keeps its own copy of every file, so a push can sit behind an older
one even after the server has pulled. Two habits keep that honest:

- CSS and JS carry an `?v=` query. Bump it in `index.html`, `404.html` and the
  posts when either changes, because those three files are the only place the
  URL appears.
- Images and fonts are cached for a year. A changed image needs a new filename
  (`weather-app-20261211.webp`), because the URL is the version; overwriting
  the old name leaves the edge serving the old bytes.

The home server is not meant to be a single point of failure.
[`worker/`](worker/README.md) holds a Cloudflare Worker that would serve the same
files from a Pages mirror whenever the tunnel is down — same URL, no redirect —
but it is not deployed yet.

## License

MIT — see [LICENSE](LICENSE).
