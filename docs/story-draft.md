# Sundar Bay: After the Water - first playable story draft

Working handoff, 4 December 2026. This is internal story and game content for review, not the itch.io submission description. The active story lives in `godot/data/story.json`, the city art mappings in `godot/data/assets.json`, and the playable scene in `godot/scenes/main.tscn`.

## What is playable now

The player is already the mayor of Sundar Bay, a fictional coastal city. A flood has damaged housing and public services. Two communities share a city but face unequal recovery. Six planning turns lead through another storm to a re-election and an epilogue. The player inspects six locations, talks to four residents, assigns two crews per turn and spends a single recovery fund. Projects take one or two turns; money carries forward. Inspecting and talking are free.

The present draft fixes the first interaction around **people, places and an action**: a short opening introduces the affected residents, then the player clicks the city and starts work. There is no separate lengthy campaign tutorial. Campaigning appears as interruptions and accountability during the term.

The central message is that political decisions affect housing, learning, jobs, public services and disaster readiness; citizens participate through questions, organizing and elections. Community members have agency. The mayor is neither the sole rescuer nor an all-powerful national leader.

## Story sequence and the player's experience

| Part | What the player sees and does | Human/emotional purpose | Draft implementation |
| --- | --- | --- | --- |
| Opening | Leela welcomes the mayor after the water recedes; Mira worries about returning home; Samir describes the school/shelter conflict. Four short lines lead to the city. | Establish urgency, empathy and a reason to care before any statistics. “Bounce back” is explicit. | Opening conversation and illustrated city present. |
| Turn 1: A place to begin | Click buildings and people, hear needs, start projects using limited funds and crews. | Agency: decide where to help first, rather than guess a correct answer. | Map selection, conversations, project cost and timing. |
| Turn 2: Two uses, one roof | Samir asks for space for lessons while the school is still housing families. Restore education access through the school's services action; housing remains separately tracked. | A real conflict between two legitimate needs. His later line combines relief and a small joke about homework. | School-service work does not automatically remove or rehouse families. |
| Turn 3: Promises meet the forecast | See a warning. Inspect exposed locations and choose preparedness work. Before time advances, a campaign claim of complete recovery is checked against the live city report. | Pressure and accountability: words and lived experience can diverge. | Fact-based claim scene; correct the statement or leave it up. Drainage needs time. |
| Storm | Rain darkens the city. Emergency crews can cover Harbor or Hillcrest; previously completed drainage protects individual locations. | Tension, followed by a chance to respond rather than an instant game-over. | Exposure outside the covered neighborhood can reduce housing/service progress. |
| Turn 4: Bounce back, together | Residents talk about mutual aid; inspect damage, continue ongoing work and redirect crews. | Resolve and community effort. People keep acting independently of the mayor. | Conditional post-storm conversations and continued projects. |
| Turn 5: Help, headlines and handouts | A grant adds three funds once. Decide whether to target displaced households, provide a broader emergency package or retain money for projects. | An immediate policy choice with electoral pressure. Arun's joke targets self-promotion, not people needing help. | Needs-based relief choices cost money and update actual local conditions. |
| Turn 6: The public record | Finish projects and answer an opposition debate question about why people should trust another term. Present results, revised priorities or an overambitious promise. | Pride, discomfort and reflection on promises. | Moderator responds to actual completed/ongoing work. No trivia quiz. |
| Election | The draft result combines conditions in each neighborhood, improvement from the starting state, whether a resident was heard and campaign accountability. | Show that politics and recovery interact; an election is not a universal measure of human worth. | Win and loss paths work. Values are uncalibrated playtest parameters. |
| Epilogue | Read a short outcome for each resident and review recent decisions. Restart is available. | A political loss does not erase useful work; a political win does not finish recovery. | Outcomes branch on relevant conditions; unfinished work is acknowledged. |

## Cast and conversation rules

- **Mira Sen** - displaced Harbor parent and neighborhood organizer. Main concern: safe, stable housing and a voice in recovery. Her line changes if housing improves, temporary capacity is added or a storm has passed. She is not a “low trust = protest punishment” trigger.
- **Arun Das** - Market Street shopkeeper. Main concern: access for workers, customers and supplies. His dialogue changes with local service recovery and the storm. Humor comes from ordinary life and political showmanship.
- **Leela Rao** - city planner. Main concern: credible timing, transparent risks and lasting infrastructure. Safety information is always available; it is not withheld because the player is unpopular.
- **Samir Khan** - teacher and organizer at the School & Shelter. Main concern: learning and safe shelter at the same time. Service recovery enables temporary education access; housing remains separately tracked.
- **Player** - sitting mayor leading the fictional Civic Renewal Alliance. No fixed face, name or gender is needed in this draft.
- **Sundar Citizens' Union** - opposition, currently represented by a question rather than a fifth character portrait. It can make a valid criticism.

Current citizen sprites are temporary Kenney RPG Urban characters. Their clothing/appearance is not final characterization; replace them with a consistent Sundar Bay style as described in `asset-recreation.md`.

## Opening text, in order

1. Leela: “The water went down three days ago. The work didn't. Welcome back to Sundar Bay, Mayor.”
2. Mira: “My daughter keeps asking when we can go home. I've run out of ways to say 'soon'.”
3. Samir: “The school is a shelter. Families need a roof; children need a classroom. We have to make room for both.”
4. Leela: “Let's help this city bounce back. Start with a neighborhood, hear people out, then send a crew. Your fund must last until the election.”

## Political detail

**Social media:** one fictional campaign post is scrutinized using the current city state. It is not a live feed, and no external account or posting is involved. The draft models whether the claim was corrected, not virality or automated persuasion.

**Freebies versus relief:** emergency support is not automatically portrayed as corrupt. The player decides on reach, urgency and opportunity cost. Short-term relief can be legitimate; unfulfilled housing and service needs remain visible afterward. There are no real-world claims that a particular policy is illegal.

**Debate:** the question is about the player's actual record. It is a short accountability moment, not a separate debate minigame. A strong-looking promise cannot instantly change incomplete work.

**Party names:** fictional names, no real logos, politicians or copied slogans. Recognizable references concern transparency, public services, promises and photo opportunities rather than accusations against actual people.

## Discoveries and mood

A noticeboard marked “?” shows a missing yellow umbrella notice. Inspect it again after turn 4 to find an updated message about its new use at a donation box. It is optional and contains no essential risk information.

Small jokes are in Arun and Samir's dialogue. Sadness comes from uncertainty over home and school; anger is suggested by claims that conflict with residents' experience; hope comes from concrete recovery. No graphic tragedy and no jokes at displaced families' expense.

## Still a draft

The active game contains one short claim scene, one relief decision and one debate question. The full election campaign, investor/redevelopment dilemma, council politics, additional branches and a separate campaign phase are not implemented. District support values are illustrative; there is no research-backed voter model. Current projects are local upgrades rather than a realistic road network or a construction economy. The setting is fictional; real policy claims need research.

No music or sound effects have been added. Animation is limited to walking proxy frames, waves, rain, hover/selection feedback and completion rings. There is no save system or verified browser export. The older JavaScript game remains an earlier prototype; open the Godot project for this draft.

## Review when you return

1. Does the opening make you care about the city before you spend money?
2. Does choosing a location and starting a project feel understandable and consequential?
3. Which character sounds most believable, and which lines need your own voice?
4. Is the campaign taking the right amount of space compared with recovery?
5. Which art direction should replace the temporary city and character sprites first?
