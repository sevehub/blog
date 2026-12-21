#import "/libs/website.typ": article
#show: article.with(
  title: "Year Review 2026",
  subtile: "A personal look back at 2026: the tools built, the lessons learned and the goals for 2027.",
  author: "SEVETECH",
  date: datetime(year: 2026, month: 12, day: 16),
  keywords: ("year review", "goals"),
)


= Year Review 2026

This blog post explores how methodical note-taking makes year-end reviews more useful. Dated, consistent notes help you see what you started, completed, or put on hold, and reveal patterns that are easy to miss when relying on memory alone. They also give next year’s goals a clearer foundation in evidence.

AI can help analyze those notes by sorting and comparing information across the year, especially when your files use a consistent structure or shared key, such as ISO week. You can then check its findings, correct anything it gets wrong, and decide what matters. Reviewing 2026 provides a starting point for making future year-end reviews easier.

= Highlights

The #link("https://tessarinseve.pythonanywhere.com/vimhomegym/")[Vim side of things grew more than I expected]. What began as a way to edit and run scripts comfortably on Windows #linl("https://github.com/sevehub/minivim")[turned into a small editor of its own], with a terminal pane built in. I am  still weighing whether to continue developing it, since the cost of maintaining this project is expected to be substantial. 

In parallel, I’ve created a set of Vim9script plugins for Bram's original Vim. This work updates my entire Vim configuration and its plugins to Vim9script. We now have a plugin for compiling documents from inside Vim, a keystroke overlay, and an #link("https://sites.google.com/view/paperstackpro/home/games")[onboarding page (Vim Homegym)]. None of this was planned as an ecosystem, but by autumn, it felt like one, and it provides a useful technical backbone.

The part that made me proudest was bridging paper and screen. #linl("https://sites.google.com/view/paperstackpro/home")[Paper notebooks remain the heart of my productivity system], but this year they got companions: a tool that turns ASCII sketches into clean diagrams, an OCR pipeline for scanning handwritten pages, an ISO and US week calendars, and more. Each one is a single file, runs in a browser and tries to do one thing well. Opening #link("https://github.com/sevehub/INK-Ascii-Diagrams")[a community repo for the diagram tool] also felt like the first time the project had a door other people could walk through.

Quieter, but just as important, was the AI layer. #link("https://www.amazon.com/dp/B0HMNZ53ZZ")[Annotating my chats with Claude in a logbook], tallying the AI work each week and turning a prompt note into a reusable skill all pointed to the same habit: documenting everything I do with AI on paper. A framework book is also slowly taking shape out of that habit. I am keeping the details to myself for now, but it is the project I most want to see finished.

= The spread behind the work

Most of this year's projects lived on a single spread of #link("https://a.co/d/0dXHDi5o")[the index card notebook]. Each spread is a simplify "Kanban board"" with four quadrants, two to a page. The left page holds **Todo** above **Doing**, and the right page holds **In Use** above **Done** (shown below). A project starts on the left and moves across to the right as it proves itself.

#image("Figures/kanban_vimplum.svg")

This framework was used to develop #link("https://github.com/sevehub/vim9-plum")[Plum, a new plugin manager for Vim]. As shown above, the board tracks the project’s key decisions, development work, real-world testing, and documentation.

The spread helps make decisions visible before coding begins, giving the real-use phase clear criteria rather than relying on impressions. It also keeps a project lean: there’s room for only four quadrants, and an empty one makes it easier to see where work has stalled.

= Lessons

A few lessons keep coming back. Single-file HTML is still the most dependable way to create something within the available budget. It is easy to fix, easy to explain and easy to share. The previously mentioned index card workflow, with its four fixed phases per task, kept things moving, and the projects that skipped it were the ones that most stalled.

The harder lesson is that building is much easier than showing. Too many tools exist quietly. #link("https://github.com/sevehub/SeveTech-Feedback")[The feedback channel on GitHub only appeared after several releases were already out], which is backwards.

I also kept circling back to the idea of a full AI productivity tutorial. It keeps coming up, but I have not tested it with a real audience, so it remains a feeling rather than a decision.


= A Year Review from Mastodon Posts

#link("https://tessarinseve.pythonanywhere.com/nws/2025-03-15.wiki.html")[Mastodon RSS feed was my first idea,] public activity could be taken from Mastodon posts filtered by year], and  #link("https://sevehub.github.io/blog/")[public blog posts for the same year]. They could show what was communicated externally, and what was formally published.

Unfortunately it did not work out, user's feed on the Vivaldi instance, only reaches back about two months. The Mastodon API has no such limit, so I used it instead. On Vivaldi Social I opened Preferences, then Development, and created a new application named year-review. I gave it read access only, since nothing in this job needs to write. The page for the application shows an access token, which works like a password.

The collecting itself is done by a small Python script. It looks up the account, asks for 40 posts at a time, leaves out replies and boosts, and keeps reading back until it reaches posts older than the chosen year. The posts are then grouped by ISO week and written to one JSON file. A single command in a Bash console produced review-2026.json. The file holds only public post data and no token, so it can be handed to Claude safely.

= How Claude read the file


Claude read the file review-2026.json. First, it checked every post date against its ISO week, which produced no mismatches. The 31 December 2025 post belongs to W01 of 2026. It then read the full text of all posts and re-read the longer ones that had been truncated. Each post was classified as done, mentioned only, or skip, and the posts were grouped by project across weeks. Empty weeks were noted, and the current ISO week, W51, was set as the last week counted. The review was then written from those groups, with ISO weeks cited inline and exact figures used only where a post states them. The first output was a full six-paragraph review, which was later shortened. The condensed two-paragraph version.


== The prompt

The prompt was:

#quote(block: true)[
  Read the attached JSON file (Mastodon posts grouped by ISO week) and write a narrated year review in plain prose.

  Before writing, work through the data silently:

  + Check every post date against its ISO week and note any mismatch.
  + Classify each post as done (built, released, fixed, decided, published), mentioned only (talks about something without showing it done), or skip (opinion, reply, boost, poll, affiliate ad, milestone such as views or subscribers).
  + Group the done and mentioned posts under consistent project names across all weeks.
  + Note weeks with no posts, and any run of 3 or more such weeks.

  Then write the review:

  - Tell the year as a story in 4 to 5 short paragraphs, in chronological order: opening phase, first real work, the turning point, the busiest stretch, the close. Cite ISO weeks inline (for example "in W33") instead of using tables or lists.
  - Say what was done and achieved, what the posts were mostly about, and how the subjects shifted over the year. Name the peak weeks and say why they stand out.
  - Include trends: ratio of talk to finished work early versus late, the longest-running subject, and any choice that changed direction (for example a platform decided, criticised, then replaced).
  - Add a final short paragraph with caveats: everything rests on the author's own announcements, some items stayed at preview or intention level, and which projects are still open at the end of the data.
]
== The result

The output, in its condensed form, was:

#quote(block: true)[
  The year starts with talk and shifts to building. W01 to W12 consist mostly of affiliate ads, polls and opinions, and W04 (8 posts) is the busiest early week with almost no finished work. The first real work appears in W13 to W16: an experimental AR sketching web app, the PaperStack Pro site and a web app paired with the Weekly Planner Notebook. The turning point is W27 and W28, with a Typst and PowerShell blog, a CSV flashcard app and a web app that exports weekly tasks to Obsidian. The Substack arc runs from the announced move in W21 to criticism in W28 and a static-site replacement in W33. W33 is the peak week, with the blog rebuild, a vim9script migration and the release of Neon Vim Gym. Late in the year, Vim becomes the main subject, Obsidian replaces Logseq (decided in W42), and Minivim reaches 1,315 lines in W45. The longest-running subject is paper notebooks and index cards, from W03 to W51.
]

= Approach to the 2027 Review

The 2026 review was mostly assembled retrospectively from entires in the #link("https://a.co/d/0hY2P8PZ")[weekly planner notebook]. That method produced a usable result, but it depended heavily on recall. For 2027, I would like to let the year generate its own record, so that the review in December is just a matter of reading and analysis.

The most natural foundation is a practice already in place. Most work with Claude concludes with #link("https://sevehub.github.io/blog/2026W42_drift-free-obsidian-vault-architecture.html")[a summary card], stored in Obsidian. Aggregated by week, these cards could form a lightweight tally of what was worked on and how far each project progressed. 

Additional perspectives may complement the tally. Claude's stored knowledge of the projects could serve as a cross-check, with the caveat that it is just a hint. If the approach proves workable, the ISO week could serve as the common key across all sources. In December, Claude could be asked to read the full record before drafting anything, beginning with a plain summary of projects and the weeks in which they were active. 

