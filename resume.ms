.\" ===========================================================================
.\" Joshua Arellano — résumé source
.\" ---------------------------------------------------------------------------
.\" The shippable artifact: index.html links to the generated resume.pdf with a
.\" plain <a download>, so downloading it needs no JavaScript at all.
.\"
.\" Rebuild after editing (from the project root):
.\"     groff -ms -Tpdf -P-pletter resume.ms > resume.pdf
.\"
.\" -ms supplies the paragraph/list macros; -P-pletter selects US Letter
.\" (gropdf defaults to A4). Everything is text, so the PDF is selectable and
.\" parses cleanly in applicant-tracking systems.
.\"
.\" The .pdfhref lines make the URLs clickable in the PDF. They are still
.\" printed as plain text, so a paper copy and a text-only ATS parse lose
.\" nothing when the link annotation is dropped.
.\" ===========================================================================

.pl 11i
.nr HM 0.35i
.nr FM 0.35i
.po 0.6i
.ll 7.3i
.ps 9
.vs 10.5p

.\" Document properties, so the PDF shows up correctly in a file list and in
.\" an ATS that reads metadata.
.pdfinfo /Title (Joshua Arellano - Resume)
.pdfinfo /Author (Joshua Arellano)
.pdfinfo /Subject (Application and Web Development student - backend internship)
.pdfinfo /Keywords (TypeScript, Express, MongoDB, Zod, React, Node.js, C#, SQL, REST)

.\" Keep link text black; the underline-free annotation still makes it
.\" clickable, and a resume should not look like a web page.
.ds PDFHREF.COLOR 0.00 0.00 0.00
.ds PDFHREF.COLOUR 0.00 0.00 0.00
.ds PDFHREF.TEXT.COLOUR black
.defcolor pdf:href.colour rgb 0.00 0.00 0.00

.\" section heading: bold, with a rule the full measure wide
.\" RS: back to the full measure. ms's .IP narrows the line length and
.\" resetting the indent alone does not restore it, so blocks start here.
.de RS
.in 0
.ll 7.3i
..

.de SHD
.RS
.sp 0.28v
.ft B
\\$1
.ft R
.br
.sp 0.04v
\\l'7.3i'
.sp 0.07v
..

.\" entry line: what it is on the left, dates or stack hard right
.de ENT
.RS
.sp 0.11v
.tl @\\fB\\$1\\fR@ @\\$2@
..

.\" bullet: its own hanging indent, so the measure stays predictable
.de BUL
.RS
.in 0.22i
.ll 7.08i
.ti -0.22i
\(bu\ 
..

.\" --- header ---------------------------------------------------------------
.ps 15
.vs 15p
.ft B
Joshua Arellano
.ft R
.ps 9
.vs 10.5p
.sp 0.14v
Application & Web Development Student \(em Backend / TypeScript
.sp 0.14v
.pdfhref W -D mailto:contact@josh-a.dev -- contact@josh-a.dev \c
\(em \c
.pdfhref W -D https://josh-a.dev -- josh-a.dev \c
\(em \c
.pdfhref W -D https://github.com/Joshua-Arellano -- github.com/Joshua-Arellano \c
\(em \c
.pdfhref W -D https://www.linkedin.com/in/josh-a--dev/ -- linkedin.com/in/josh-a--dev
.ps 9
.vs 10.5p

.SHD SUMMARY
.nh
Application & Web Development student (expected 2027) building type-safe APIs and
developer tooling: an API in TypeScript and Express with 17 REST endpoints and Zod
validation, plus this site by hand. Seeking a 2027 backend or full-stack internship.
.hy

.SHD SKILLS
.RS
\fBLanguages:\fR TypeScript, JavaScript, C#, SQL, Lua, HTML/CSS
.sp 0.07v
\fBFrameworks:\fR React, Next.js, Express, Node.js, .NET / ASP.NET
.sp 0.07v
\fBData:\fR MongoDB, PostgreSQL, MySQL
.sp 0.07v
\fBTools:\fR Git, Linux (Arch), Zod, REST, Vite, Shopify

.SHD PROJECTS
.ENT "Exploitibur" "TypeScript \(em Express \(em MongoDB \(em Zod \(em Better Auth"
.BUL
17 REST endpoints under /issues covering create, triage, assignment, comments,
test cases and time logging.
.BUL
Validates every body, query and parameter with Zod at the edge; bad input returns a 400
naming the field instead of reaching a controller.
.BUL
Stores one issue as one document with embedded comments, test cases and time logs, so
reads are a single lookup; listing adds search and pagination.
.BUL
Separates the app from the server so the integration suite runs without a live database.
.RS
.ps 8.6
.vs 10p
\fIDeployed on Cloud Run:\fR \c
.pdfhref W -D https://exploitibur.tech -- exploitibur.tech
.ps 9
.vs 10.5p

.ENT "Snacking Spider Hobbies" "Next.js \(em TypeScript \(em Shopify \(em Supabase"
.BUL
Storefront for a crochet studio: Shopify catalogue and checkout, Supabase commissions and
chat, plus a role-guarded owner dashboard for listings, orders and content.

.ENT "josh-a.dev" "HTML \(em CSS \(em JavaScript"
.BUL
One-page portfolio and blog written by hand: no framework, no bundler, no build step,
no JavaScript dependencies.
.BUL
22 themes, keyboard navigation and a terminal overlay, with a JS-off fallback that
leaves every section readable.

.ENT "Weather App" "React \(em OpenWeatherMap"
.BUL
React app that fetches live weather for any city and renders it responsively;
open source at github.com/Joshua-Arellano/weather-app.

.ENT "Video Game Storage" "HTML5 \(em CSS3 \(em Vanilla JS"
.BUL
Browser app to catalog and manage a video game collection.

.ENT "Emulator Frontend" "C# \(em MySQL"
.BUL
Desktop CRUD app over MySQL to manage an NES library, view manuals and launch games.

.SHD EXPERIENCE
.ENT "Kitchen Staff \(em Lead Baker, Kaldi's Coffee" "2024 \(en present"
.BUL
Promoted to lead baker; ran bakery production through peak shifts and kept service
on schedule.
.BUL
Trained new staff on recipes and standards, and managed inventory with FIFO rotation
to limit stockouts and waste.

.ENT "Ice Cream Manufacturer, Clementine's Creamery" "2020 \(en 2021"
.BUL
Produced ice cream from scratch and prepped ingredients for every retail location
across two summer seasons.

.SHD EDUCATION
.ENT "Ranken Technical College" "2025 \(en 2027"
.RS
Application & Web Development (AWD) \(em capstone in full-stack web apps and database-driven desktop tools.

.ENT "Pacific High School \(em Diploma" "2019 \(en 2025"
