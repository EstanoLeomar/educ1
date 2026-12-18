# Curriculum review notes (for teacher confirmation)

The app follows PEDAGOGICAL-FINAL-na-jud.docx. The official content was preserved; the items below need a teacher's decision.
The same notes appear in the Teacher Dashboard → Reports → Curriculum review notes.

## A. Competency headings that do not match their own content
| Week | Heading in document | What the chunk, objectives, story and activities actually cover |
|---|---|---|
| 3 | IDENTIFYING FLASHBACK | characters, setting, important details, events, moral lesson (the story has no flashback) |
| 4 | INTERPRETING HYPERBOLE | important details, cause and effect, moral lesson (no hyperbole in the story) |
| 5 | INTERPRETING IRONY | setting, details, vocabulary in context, character actions, moral lesson (no irony in the story) |
| 6 | INFERRING THE AUTHOR'S PURPOSE, MESSAGE, AND TARGET AUDIENCE | setting, events, character actions, environmental message (no author's-purpose / audience task) |

The app teaches and assesses the stated competency chunk and does not invent flashback, hyperbole, irony or author's-purpose lessons. The official heading is kept in the data (`officialHeading`).

## B. Missing source content (drafts written for the prototype)
- **Week 7 story** "The Secret of the Broken Bridge" — no passage in the document. Draft written from the description; the story pauses before the ending.
- **Week 8 story** "The Choice That Made a Difference" — no passage; draft written to match PLAY items 55–60 (Ana and Luis).
- **Pre/post assessment** — described but no items supplied; the comparison report is empty.
- **Vocabulary definitions/examples** (all weeks except where the document names the word) were written by the app.
- **LEARN cards** reuse the document's definitions and add examples taken from the stories.
- EXPLORE/SIMULATE wrong options (distractors) were reused from PLAY distractors or written by the app (Weeks 3–8).
- Badges not named in the document: Week 2 "Timeline Keeper", Week 8 "Meaning Maker".

## C. Assessment and scoring inconsistencies
- The document describes "five-item" / "5 points, 4 of 5" challenges but lists 6–8 sample items per week (W1: 8, W2: 8, W3: 8, W4: 8, W5: 8, W6: 8, W7: 6, W8: 6). The app uses **all listed items** and the **80% rule** (7 of 8, 5 of 6). Set `challengeItemLimit = 5` to switch to random 5-item challenges.
- Week 1 LEARN mentions "ten comprehension questions"; only eight items are listed.
- **Answer key error, item 47 (Week 6):** the key says D ("threw it toward the bush") but the story says Jea put the bottle in the trash bag (C). The app scores **C**.
- Duplicate or near-duplicate items kept as in the document: 20/23 (W3), 36/39 (W5), 44/47 (W6), 49/50 (W7).
- Week 6 items "4." and "5." were treated as items 47 and 48.
- Week 3 EXPLORE lists a "plastic bags and paper on the ground" card but no matching category; the card was left out.

## D. Other
- The UI reference image shows a dry-soil problem in the Week 1 garden, the document says heavy rain made the soil too wet. The app follows the document; the reference-image crops are used only as illustrations.
- Objectives that rely on class discussion (Week 7 and 8, third objective) cannot be measured by the app.
- Written answers (Week 4 organizer, Week 6 sentence frame, Week 8 summary and real-life connection) are saved for teacher review and are not auto-scored.
