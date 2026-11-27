# Sundar Bay: After the Water
## Complete player journey and gameplay specification

**Working design v1.1 · 28 November 2026 · two-person team**

This extends Dheer's draft and the integrated plan. The team has accepted the direction: unequal flood recovery, a political management/story hybrid, a second storm and a re-election. This document makes concrete working design decisions for a first playable version; implementation details and balance remain subject to playtesting. It is an internal planning document, not an itch.io description.

## 1. What the game is saying

Politics shapes who has safe housing, whose school reopens, whether people can reach work, whose voice is heard and how the next disaster is handled. Elections matter because leadership and public accountability affect those choices. Politics is also something residents participate in between elections: through organizing, asking questions, scrutinizing decisions and helping one another.

The game should not argue that one party, political ideology or simple policy always solves everything. It should show that political choices have human consequences, that residents have agency, and that the pursuit of votes can either support or undermine long-term recovery. The central social issue is unequal recovery from flooding, linked to housing, education, livelihoods, access to services, participation and public accountability.

**Theme:** Bounce Back! appears in the opening recovery, the player's ability to revise a failed plan, the second storm and the community's later response. Re-election does not magically repair the city; losing does not erase work that helped people.

## 2. The player experience at a glance

- Role: player is the sitting mayor of Sundar Bay, seeking re-election after a major flood.
- Main actions: inspect districts, talk to people, allocate a finite budget, start recovery projects, respond to events and make campaign decisions.
- Run: short introduction and commitments; six turns with a storm during turn 4; final campaign/debate and election; outcome and epilogue.
- Target: 12-15 minutes, a hypothesis to measure in playtesting. Use fewer scenes if it runs longer.
- Platform: browser playable on itch.io; mouse and keyboard where possible. Single player; playable from beginning to ending without an account or internet services beyond loading the game.
- No separate full campaign simulator, procedural open world or real-world election model. Politics occurs throughout recovery and intensifies near the vote.

## 3. Setting, factions and characters

Sundar Bay is a fictional coastal city in a fictional country. Harbor is low-lying, heavily damaged and has many displaced families. Hillcrest has more intact housing but also relies on citywide transport, schools and services. Each has people with diverse and changing views. Use fictional parties and original symbols. Player coalition: **Civic Renewal Alliance**. Opposition: **Sundar Citizens' Union**. Names and affiliations are provisional production choices, not copies of real organizations.

**Mira Sen** - displaced Harbor parent and neighborhood organizer. Wants safe housing, reliable information and a meaningful say; mobilizes residents regardless of her opinion of the mayor. Her story is not reducible to trust.

**Arun Das** - Harbor shopkeeper. Wants workers and customers to return, access to transport and a viable business; can join mutual aid or adjust shop hours depending on circumstances.

**Leela Rao** - city planner. Explains project timing, uncertainty, safety and capacity; provides professional risk information irrespective of political trust.

**Samir Khan** - teacher and community organizer. Wants access to education while displaced families still need safe shelter; helps organize solutions when resources allow.

**Player** - mayor, with no required name, gender or portrait. **Opposition spokesperson** exists as a name in debate and reports for MVP, not a fifth fully illustrated character. Individual residents may disagree with both parties.

## 4. Introduction: first 90 seconds

1. **Title and controls:** Start, continue if implemented, settings, credits. Settings includes music/sound volume and mute. On starting, explain that the game uses a fictional city; game audio begins only after player interaction. Continue is stretch unless save works reliably.
2. **Cold open:** A short visual of water receding and a city map. A banner or notice includes the words “Bounce Back!” The player sees school-shelter activity. The message is also expressed through the task, not just the phrase.
3. **One-screen briefing:** Harbor and Hillcrest have different damage; a school is sheltering families; recovery funds and time are limited; an election will follow. Player's immediate goal is to review the city and choose how to begin.
4. **Guided interaction:** Highlight the Harbor map area and school. The player inspects them, then hears a short perspective from Mira and Samir. Each interaction should be skippable only after the essential information is visible elsewhere.
5. **Promises:** Choose two of four visible commitments: safe housing access; education access; flood preparedness; livelihoods. Each promise shows what would count as progress and its deadline if any. No unachievable trap; allow player to review later.
6. **First planning move:** Allocate from a shared finite recovery fund and start a project. A visible confirmation summarizes costs, timing and likely effects. The player sees a small, interpretable change and an outstanding problem.

The target is the first substantive decision within about one minute, but actual pacing must be tested.

## 5. Main screen and controls

**City map:** two clickable districts and the school/clinic/transport as simple landmarks. Each district has a text label and icon, so color is not the only cue. A visual state (damaged, recovering, restored) follows actual conditions, not a single arbitrary score.

**City report:** available budget, current turn, progress toward safe housing, service access and flood readiness in each district. Use descriptive categories or ranges rather than falsely precise real-world predictions. Show the limits of what the city knows.

**Projects:** each card shows cost estimate, affected area, duration, expected effect, dependencies and uncertainty. Funding comes out of a **single persistent fund**, not a full replacement budget every turn. If new money arrives, show its source and any conditions.

**People and inbox:** a small list of available conversations and notices; selecting one shows its time/action cost and relevance. No crucial risk information is hidden because a character dislikes the player.

**Promises and decisions:** show the two commitments, progress/status and reasons; show a short history of choices and outcomes. ‘At risk’ means visible facts suggest a goal may not be reached. Communicating a revision does not automatically erase the original commitment.

**Actions:** start with a test value of two actions per turn. Meeting someone, conducting a public meeting or launching a project can cost an action. Inspecting core information should not cost actions; players must be able to understand the situation before committing. The displayed cost and funds update before confirmation. A simple, consistent back/cancel option prevents accidental spending.

**Inputs:** clickable controls with keyboard-focus labels; ensure text readable, descriptive labels for conditions, and no essential information communicated by sound/color alone. Test interaction in actual itch.io browser embed.

## 6. Projects and simulation

MVP project menu (names/costs to test):

- Temporary housing support: helps provide safer space to displaced residents; requires available capacity.
- Temporary classrooms or school-access support: enables learning while the school is still used for shelter; does not automatically house displaced people.
- Bus-route repair: improves access to work, school and services in both neighborhoods.
- Drainage work: can improve flood readiness in a selected area; requires time and may have partial benefit while in progress.
- Housing planning: develop a voluntary, safer longer-term option with resident participation. Construction beyond the current term can be shown as a continuing project.

Players can launch, fund or revise projects when rules allow. Do not automatically undo funded progress or move households without a clearly presented decision and consequences. The exact values for money, actions, duration and effects are prototype parameters, not verified public-policy models.

### Dynamic causality

Maintain a small set of conditions and recorded choices, rather than predetermined scores per button. People react to actual results, promises, how decisions were made and their own needs. For example, a temporary classroom can help Samir's students while Mira's family remains displaced; neither effect erases the other. Project delays may use limited seeded variation only after deterministic behavior works; disclose uncertainty and explain outcomes. Avoid arbitrary universal thresholds and invisible punishments.

Communities can organize, support or criticize the administration based on context. A protest highlights a grievance and may open dialogue; it does not automatically steal an action. A public meeting may surface overlooked needs, but is not a magic trust reward. Leela always shares important safety information.

## 7. Detailed story and turn flow

### Prologue - “The water went down. The work didn't.”

The player visits the map and learns about the school shelter. Mira describes the immediate need for stable housing; Samir explains schooling disruption. The mayor makes two transparent commitments, chooses an initial allocation and launches a project. The city gets a small visual update; the game clearly reports what is still unresolved.

**Emotion:** urgency, responsibility and a little hope. A background notice or a dry bureaucratic joke may provide humanity without trivializing the disaster.

### Turn 1 - Immediate needs

The player inspects both districts, hears at least one resident and decides whether to prioritize shelter, education access, bus access or readiness. They can choose a mix subject to funding and action limits. A report shows project progress and unmet needs. Campaign notices remind the mayor that promises will be evaluated later.

**Player learns:** visible needs compete for limited resources. People can agree on the problem yet differ on the priority.

### Turn 2 - The school and the shelter

The school event becomes active if it is still sheltering residents and education is disrupted. Mira and Samir present their needs. The player can combine available actions: fund a temporary classroom, arrange verified alternative capacity, or phase a plan over time. If a desired action is unavailable, the interface explains why. No option is framed as a secret perfect answer.

A public-meeting opportunity may reveal needs and affect how plans are received; it uses time but does not impose a universal delay. The player sees the results and who is still waiting.

**Emotion:** empathy and tension. Optional gentle humor comes from a poorly designed form, not from residents' suffering.

### Turn 3 - Money, claims and influence

A waterfront investor offers funding tied to redevelopment. The offer reveals its terms: estimated funds, timing, potential housing impacts and unknowns. The player can examine it, negotiate conditions if implemented, or decline. Negotiation should have a visible time cost and may fail; never imply a private investor is automatically malicious or automatically beneficial. In a smaller MVP, replace negotiation with a transparent accept/decline choice and a clear comparison.

A local social post claims the city is “fully recovered.” The player can compare it with the report and a resident's experience, then decide whether to correct the campaign message or let it stand. Show the distinction between campaign messaging, mistakes and verified false claims. The game need not ask the player to create propaganda; it should let them see the consequences of misleading claims and decide how to respond.

Leela gives the storm briefing regardless of prior trust. The player sees preparation options and what is unfinished.

**Emotion:** anger or unease when public claims conflict with lived reality; uncertainty about imperfect options.

### Turn 4 - Storm

A warning arrives. The player chooses one emergency focus with clear constraints, such as evacuation support, clinic protection or extra temporary shelter, alongside previously available city preparations. The storm is represented by simple map changes and a short report. Damage depends on relevant readiness, exposure and project progress; limited uncertainty is disclosed rather than used to create invisible punishment. Community groups contribute independently.

**Emotion:** tension and vulnerability. Keep this sequence short and accessible; avoid flashing effects and overly graphic imagery.

### Turn 5 - The second bounce back

The player reviews damage and meets residents again. Previous choices affect their situations and dialogue. The player reallocates remaining funds, continues or changes projects and responds to priorities that have changed. Some consequences may last, but a poor earlier choice must not make meaningful recovery impossible.

**Emotion:** grief, resolve and hope. The game should acknowledge community action, not present the mayor as the only person capable of helping.

### Turn 6 - Campaign and accountability

The mayor still has a final governing decision. Election coverage then asks them to explain recovery and their commitments. The player chooses how to use limited campaign time: hold a listening meeting, prepare an evidence-backed update, participate in a debate, or support outreach. The MVP can present two campaign choices rather than simulate multiple campaign systems.

**Social media and propaganda:** Show a fictional feed containing a campaign claim, a resident's lived experience and a checkable city report. The player can verify, correct their own statement or communicate with caveats. An uncorrected misleading statement might briefly reach more people, but later scrutiny and people's actual experiences can affect responses. Do not make falsehoods a guaranteed win or treat all criticism as misinformation. Do not require real social accounts, user-generated posts or online moderation.

**Freebies and public support:** An opponent or adviser proposes a short-term giveaway or relief measure. The player sees budget, delivery method, beneficiaries, whether it meets a genuine need, timing and trade-offs. Essential emergency help can be a legitimate policy; do not portray every public benefit as an unethical “freebie.” A targeted campaign giveaway can raise fairness or accountability concerns. The player can favor a needs-based, transparent approach, choose a short-term measure or decline, with outcomes derived from available funds and delivery. Avoid implying a legal judgment about a real country's rules.

**Debate:** Offer a short interaction with an opposition spokesperson. The player chooses a priority or argument and responds to a question based on their record; an on-screen fact summary is available. The opposition can make a valid criticism or propose a reasonable alternative. The debate should not be won through a trivia quiz or require a perfect political speech.

**Emotional target:** pride, discomfort, accountability and reflection. The mayor must face what actually happened, not only what they intended.

### Election and epilogue

Residents vote after reviewing recovery, commitments and their own circumstances. The vote is calculated from a small, documented combination of district conditions, relevant promises and relationships, not a single trust meter. If limited variability is added it must be seeded, tested and modest. Do not force results to be close; allow clearly poor or strong performance to matter. Show votes by district or a simple total with a short explanation, not fabricated statistical detail.

**Political win:** A majority votes for the player. The game presents a victory outcome, but the epilogue can still show people waiting for housing or promises in progress.

**Political loss:** The player does not receive a majority. The game continues to a complete epilogue that recognizes any completed or ongoing projects and unresolved needs. Do not depict losing as proof that helping people was pointless.

**Outcome beyond the vote:** Show changes in Harbor and Hillcrest, each named person's situation, promise status and remaining work. Social recovery and political victory can diverge. Explicitly label incomplete projects and acknowledge uncertainty about the future.

## 8. Social issues and message: concrete treatment

- **Housing and displacement:** where do households live while rebuilding happens? Show stability and agency, not a single housing score.
- **Unequal exposure:** the same flood can have different effects across neighborhoods. Both areas have needs; do not make residents into stereotypes.
- **Education access:** students need learning while buildings serve other urgent uses.
- **Jobs and mobility:** reopening a business depends on workers and customers being able to travel and find stable housing.
- **Public participation:** residents know things a city report may miss. Their organizing matters between elections.
- **Accountability and communication:** contrast public claims with observable progress; let players correct mistakes.
- **Short- vs long-term politics:** compare immediate help, prevention and election incentives without calling all social assistance a bribe.

The political message emerges through consequences: an election determines who has authority, and decisions made in office affect everyday life; citizens and institutions also shape outcomes. Avoid a final lecture or implying that voting alone solves systemic issues.

## 9. Emotional and audiovisual direction

Use short recurring scenes, evolving surroundings and specific character callbacks. Humor comes from everyday life and bureaucracy; sadness comes from loss or delays; anger comes from unheard needs or misleading communication; hope comes from progress and collective action. No graphic disaster scenes and no jokes at victims' expense.

Visuals: human-made, readable stylized city map, two districts, up to three shared area states and four simple portraits. Avoid an expensive 20-block-by-five-state asset requirement. Make changes correspond to outcomes. Prioritize readable text over visual noise.

Audio: one original or permitted licensed human-created theme, with quiet piano/plucked notes and a warm restrained atmosphere. If possible, create calmer, storm and post-storm variations of the same melody. Keep dialogue readable without audio; provide mute/volume. Ambience such as rain, paper and distant city sounds can be recorded or properly licensed. No AI-generated music/art. The internal team must document license sources.

## 10. Discoverable detail / easter egg shortlist

1. A lost umbrella notice returns with a small update at the end, if inspected.
2. The tea stall has an evolving chalkboard joke about the city's paperwork.
3. A mark showing past water height reveals an optional resident memory; later a child adds a mark of their own.
4. A bus schedule starts covered in correction slips and becomes legible as service recovers.
5. A campaign poster shows a promise early; the newspaper later checks what actually happened.
6. A worn ‘Bounce Back’ banner is gradually repaired by residents.

Ship the poster callback and one humorous visual detail first; add the others only if the full loop works. Optional discoveries must never contain information essential to safe or informed choices.

## 11. Technical implementation outline and acceptance tests

Suggested architecture, not engine-specific: a state object holds turn, fund balance, district conditions, project progress, promises, event flags, campaign choices and a random seed if applicable. Every action checks prerequisites, records changes and produces a readable consequence entry. Scenes choose text based on relevant conditions. No online account, social feed, live data or backend required.

Acceptance checks:
1. Player can start, choose promises, make a planning decision, advance turns, see the storm, recover, reach election and restart.
2. Fund balance persists; project cost cannot be spent twice; impossible actions explain why.
3. School reopening does not silently evict families; storm warnings are always available; people respond to events that actually occurred.
4. At least two plausible strategies produce distinct and understandable results, including both win and loss endings.
5. Campaign claims and debate draw on actual game state; all political options have visible limits, costs or consequences.
6. Same initial state, choices and seed produce the same result. No random event without a communicated range or explanation.
7. All essential information remains accessible without sound and without interpreting color alone. Browser input and audio start work on itch.io.
8. Human-made or properly licensed assets, credits and a public source repository are in place. Team members write the itch.io description themselves.

## 12. Scope and release gates

**Must-have:** two districts; four recurring characters using simple presentation; one persistent fund; 3-4 projects; one school event; one campaign interaction combining a claim and debate question; storm; recovery; two political outcomes and a compact epilogue. Test that the whole run works before adding extras.

**Should-have:** investor dilemma, transparent relief/giveaway discussion, distinct promise callbacks, two easter eggs and original audio. Integrate if the core loop works.

**Stretch:** multiple campaign channels, more projects, fully branching negotiations, extra characters, sophisticated animations and variable layered soundtrack. Cut first if the deadline approaches.

**Team sequence:** 28 Nov lock scope and paper-test; 29 Nov first playable turn; 30 Nov complete rough journey; 1 Dec story and visual/audio pass; 2 Dec playtest and browser testing; 3 Dec submit in the evening IST. These are targets, not evidence work is already done.

## 13. AI and research constraints

Harvest's page says AI-generated assets are prohibited, no more than one-third of a project may be written using AI, and the game description may not be written using AI. It does not specify how to measure the proportion; ask the organizers and keep an authorship log. These documents are AI-assisted planning material and must not be used as an AI-written itch.io description. The team should author the final game description, and should track any code or in-game text derived from AI when assessing the rule. Verify any real disaster, political or policy facts before presenting them as factual; this is a fictional simulation and its numbers are playtest placeholders.

Official rules: https://itch.io/jam/harvest
