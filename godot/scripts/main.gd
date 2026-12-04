extends Control
## First story-and-gameplay draft. Presentation and narrative assets are kept separate.
const CityView = preload("res://scripts/city_view.gd")
const DATA := [
 {"name":"Harbor Homes","area":"Harbor","housing":0,"services":1,"safety":0},
 {"name":"Market Street","area":"Harbor","housing":1,"services":0,"safety":0},
 {"name":"School & Shelter","area":"Harbor","housing":0,"services":0,"safety":1},
 {"name":"Hillcrest Homes","area":"Hillcrest","housing":2,"services":1,"safety":1},
 {"name":"City Clinic","area":"Hillcrest","housing":1,"services":0,"safety":1},
 {"name":"Bus Station","area":"Hillcrest","housing":1,"services":0,"safety":1}
]
const PROJECTS := {
 "repair":{"name":"Repair local housing","cost":3,"time":2,"stat":"housing"},
 "shelter":{"name":"Provide temporary shelter","cost":2,"time":1,"stat":"housing"},
 "drainage":{"name":"Improve drainage","cost":3,"time":2,"stat":"safety"},
 "services":{"name":"Restore local services","cost":2,"time":1,"stat":"services"}
}
const NAMES := ["Mira", "Arun", "Samir", "Leela", "Leela", "Arun"]
var sites: Array = []
var ongoing: Array = []
var selected := 0
var turn := 1
var funds := 14
var slots := 2
var phase := "intro"
var claim_corrected := false
var campaign_answer := ""
var relief_answer := ""
var met: Dictionary = {}
var flags: Dictionary = {}
var history: Array = []
var completed := 0
var summary := "A city recovering. A community deciding what comes next."
var story: Dictionary = {}
var dialogue_lines: Array = []
var dialogue_index := 0
var city
var ui: Control
var chapter_label: Label
var status: Label
var site_heading: Label
var details: Label
var condition_label: Label
var notice: Label
var actions: VBoxContainer
var advance_button: Button
var chapter_button: Button
var progress: Label
var dialogue: PanelContainer
var dialogue_portrait: TextureRect
var dialogue_speaker: Label
var dialogue_text: Label
var dialogue_actions: HBoxContainer

func _ready():
 set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
 mouse_filter = Control.MOUSE_FILTER_IGNORE
 story = JSON.parse_string(FileAccess.get_file_as_string("res://data/story.json"))
 _set_theme()
 city = CityView.new()
 city.residents = story.residents
 city.site_selected.connect(_select_site)
 city.resident_selected.connect(_talk)
 city.notice_selected.connect(_easter)
 add_child(city)
 _setup_ui()
 _refresh()
 _show_lines(story.intro)

func _set_theme():
 var theme_value = Theme.new()
 theme_value.default_font_size = 17
 theme_value.set_color("font_color", "Label", Color("244b43"))
 theme_value.set_color("font_color", "Button", Color("244b43"))
 theme_value.set_color("font_hover_color", "Button", Color("244b43"))
 theme_value.set_color("font_pressed_color", "Button", Color("244b43"))
 theme_value.set_color("font_disabled_color", "Button", Color("84978a"))
 theme_value.set_stylebox("panel", "PanelContainer", _box("fff8e7", "b8c9b8", 14, 16))
 theme_value.set_stylebox("normal", "Button", _box("e5eee0", "b0c4b1", 9, 10))
 theme_value.set_stylebox("hover", "Button", _box("fff0c5", "d89b40", 9, 10))
 theme_value.set_stylebox("pressed", "Button", _box("f4d99c", "b78339", 9, 10))
 theme_value.set_stylebox("focus", "Button", _box("ffffff00", "ce8b35", 9, 2))
 theme_value.set_stylebox("disabled", "Button", _box("e9ebdd", "c9d2c1", 9, 10))
 theme = theme_value

func _box(fill: String, border: String, radius: int, pad: int) -> StyleBoxFlat:
 var b = StyleBoxFlat.new()
 b.bg_color = Color(fill)
 b.border_color = Color(border)
 b.set_border_width_all(1)
 b.set_corner_radius_all(radius)
 b.content_margin_left = pad
 b.content_margin_right = pad
 b.content_margin_top = pad
 b.content_margin_bottom = pad
 return b

func _label(text_value: String, size_value := 17) -> Label:
 var l = Label.new()
 l.text = text_value
 l.add_theme_font_size_override("font_size", size_value)
 return l

func _setup_ui():
 ui = Control.new()
 ui.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
 ui.mouse_filter = Control.MOUSE_FILTER_IGNORE
 add_child(ui)
 var top = PanelContainer.new()
 top.position = Vector2(20, 16)
 top.size = Vector2(1240, 62)
 ui.add_child(top)
 var top_row = HBoxContainer.new()
 top_row.add_theme_constant_override("separation", 20)
 top.add_child(top_row)
 var title = _label("Sundar Bay", 25)
 title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
 top_row.add_child(title)
 status = _label("", 17)
 top_row.add_child(status)
 advance_button = Button.new()
 advance_button.text = "End turn  →"
 advance_button.custom_minimum_size = Vector2(154, 40)
 advance_button.pressed.connect(_advance)
 top_row.add_child(advance_button)
 chapter_label = _label("After the Water", 23)
 chapter_label.position = Vector2(35, 92)
 ui.add_child(chapter_label)
 chapter_button = Button.new()
 chapter_button.text = "This turn's briefing"
 chapter_button.position = Vector2(728, 91)
 chapter_button.size = Vector2(204, 37)
 chapter_button.add_theme_font_size_override("font_size", 15)
 chapter_button.pressed.connect(_briefing)
 ui.add_child(chapter_button)
 var side = PanelContainer.new()
 side.position = Vector2(968, 98)
 side.size = Vector2(292, 505)
 ui.add_child(side)
 var col = VBoxContainer.new()
 col.add_theme_constant_override("separation", 8)
 side.add_child(col)
 site_heading = _label("", 22)
 col.add_child(site_heading)
 details = _label("", 15)
 details.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 details.custom_minimum_size.x = 258
 col.add_child(details)
 condition_label = _label("", 15)
 col.add_child(condition_label)
 actions = VBoxContainer.new()
 actions.add_theme_constant_override("separation", 7)
 col.add_child(actions)
 progress = _label("", 14)
 progress.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 col.add_child(progress)
 var footer = PanelContainer.new()
 footer.position = Vector2(28, 620)
 footer.size = Vector2(1224, 150)
 ui.add_child(footer)
 var footer_col = VBoxContainer.new()
 footer_col.add_theme_constant_override("separation", 8)
 footer.add_child(footer_col)
 footer_col.add_child(_label("THE CITY REMEMBERS", 13))
 notice = _label("", 17)
 notice.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 footer_col.add_child(notice)
 var tip = _label("Buildings: inspect & send crews   •   People: talk   •   !: a conversation   •   ?: optional discovery", 14)
 tip.add_theme_color_override("font_color", Color("687e6f"))
 footer_col.add_child(tip)
 _setup_dialogue()

func _setup_dialogue():
 dialogue = PanelContainer.new()
 dialogue.position = Vector2(28, 614)
 dialogue.size = Vector2(1224, 168)
 ui.add_child(dialogue)
 var row = HBoxContainer.new()
 row.add_theme_constant_override("separation", 18)
 dialogue.add_child(row)
 dialogue_portrait = TextureRect.new()
 dialogue_portrait.custom_minimum_size = Vector2(58, 88)
 dialogue_portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
 dialogue_portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
 dialogue_portrait.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
 row.add_child(dialogue_portrait)
 var col = VBoxContainer.new()
 col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
 col.add_theme_constant_override("separation", 8)
 row.add_child(col)
 dialogue_speaker = _label("", 18)
 col.add_child(dialogue_speaker)
 dialogue_text = _label("", 17)
 dialogue_text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 dialogue_text.custom_minimum_size = Vector2(900, 53)
 col.add_child(dialogue_text)
 dialogue_actions = HBoxContainer.new()
 dialogue_actions.add_theme_constant_override("separation", 10)
 col.add_child(dialogue_actions)

func _clear(container: Node):
 for child in container.get_children():
  container.remove_child(child)
  child.queue_free()

func _action(text_value: String, callback: Callable, target: Node = null) -> Button:
 var b = Button.new()
 b.text = text_value
 b.add_theme_font_size_override("font_size", 15)
 b.custom_minimum_size = Vector2(0, 41)
 b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
 b.pressed.connect(callback)
 (actions if target == null else target).add_child(b)
 return b

func _begin():
 sites = DATA.duplicate(true)
 ongoing = []
 selected = 0
 turn = 1
 funds = 14
 slots = 2
 phase = "play"
 claim_corrected = false
 campaign_answer = ""
 relief_answer = ""
 met = {}
 flags = {}
 history = []
 completed = 0
 summary = "Begin with a conversation or a project. The fund and two crews are yours to allocate."
 _refresh()
 _briefing()

func _refresh():
 _clear(actions)
 advance_button.visible = phase == "play"
 status.text = "Fund %s     Crews %s / 2     Turn %s / 6" % [funds, slots, turn]
 chapter_button.visible = phase == "play"
 notice.text = summary
 city.set_snapshot(sites, ongoing, selected, phase, turn)
 chapter_label.text = "After the Water" if phase == "intro" else story.chapters[turn - 1].title
 progress.text = ""
 if phase == "intro":
  site_heading.text = "A city. A second chance."
  details.text = "A flood has exposed the differences between Harbor and Hillcrest. You hold office; six turns from now, the city votes."
  condition_label.text = "Talk. Plan. Repair. Adapt."
  _action("Begin recovery  →", _begin)
 elif phase == "play":
  var site = sites[selected]
  site_heading.text = site.name
  details.text = site.area + "  ·  " + NAMES[selected]
  condition_label.text = "Housing: %s\nServices: %s\nFlood readiness: %s" % [_condition(site.housing), _condition(site.services), _condition(site.safety)]
  _action("Talk to " + NAMES[selected], _talk.bind(NAMES[selected]))
  for key in PROJECTS:
   var p = PROJECTS[key]
   var b = _action("%s\n%s funds · %s turn%s" % [p.name, p.cost, p.time, "s" if p.time > 1 else ""], _build.bind(key))
   b.custom_minimum_size.y = 49
   b.disabled = not _can_build(key)
   b.tooltip_text = _project_hint(key)
  var running: Array = []
  for job in ongoing:
   if int(job.site) == selected: running.append("%s: %s turn(s) left" % [PROJECTS[job.kind].name, job.remaining])
  progress.text = "\n".join(running) if not running.is_empty() else "One project uses one crew.\nInspecting and talking are free."
 elif phase == "storm":
  site_heading.text = "The storm returns"
  details.text = "Completed drainage protects locally. Emergency crews can cover one neighborhood. Unprotected exposed places may lose progress."
  condition_label.text = "Your earlier work affects the damage."
  _action("Cover Harbor", _storm.bind("Harbor"))
  _action("Cover Hillcrest", _storm.bind("Hillcrest"))
 elif phase == "ending":
  var result = _result()
  site_heading.text = "Re-elected" if result.won else "Election lost"
  details.text = "Draft district result:\nHarbor: %s%%\nHillcrest: %s%%\n\n%s projects completed." % [result.harbor, result.hillcrest, completed]
  condition_label.text = "The work outlasts election night."
  _action("Read the city epilogue", _epilogue)
  _action("Review decisions", _review)
  _action("Play again", _begin)
 city.interactive = phase == "play" and not dialogue.visible

func _condition(value: int) -> String:
 return ["critical", "limited", "improved"][clampi(value, 0, 2)]

func _select_site(index: int):
 if phase != "play": return
 selected = index
 summary = "%s: decide what the next crew should do. Each location has different needs." % sites[index].name
 _refresh()

func _can_build(kind: String) -> bool:
 if phase != "play" or slots <= 0 or funds < PROJECTS[kind].cost: return false
 var site = sites[selected]
 var cap = 1 if kind == "shelter" else 2
 if int(site[PROJECTS[kind].stat]) >= cap: return false
 for job in ongoing:
  if int(job.site) != selected: continue
  if job.kind == kind: return false
  if kind in ["repair", "shelter"] and job.kind in ["repair", "shelter"]: return false
 return true

func _project_hint(kind: String) -> String:
 if kind == "repair": return "Two turns. Repairs nearby housing; does not instantly solve every housing need."
 if kind == "shelter": return "One turn. Raises critical housing to temporary capacity; does not replace long-term homes."
 if kind == "drainage": return "Two turns. Improves this location's protection before the next storm."
 return "One turn. At the school this enables temporary classes without evicting shelter families."

func _build(kind: String):
 if dialogue.visible or not _can_build(kind): return
 var p = PROJECTS[kind]
 funds -= p.cost
 slots -= 1
 ongoing.append({"kind":kind, "site":selected, "remaining":p.time})
 summary = "%s started at %s. %s fund(s) spent; %s turn(s) until completion." % [p.name, sites[selected].name, p.cost, p.time]
 history.append(summary)
 _refresh()

func _advance():
 if phase != "play" or dialogue.visible: return
 if turn == 3 and not flags.has("claim"):
  _event("claim")
  return
 if turn == 5 and not flags.has("relief"):
  _event("relief")
  return
 if turn == 6 and not flags.has("debate"):
  _event("debate")
  return
 var just_finished: Array = []
 for job in ongoing:
  job.remaining -= 1
  if int(job.remaining) <= 0:
   var site = sites[job.site]
   if job.kind == "repair": site.housing = 2
   elif job.kind == "shelter": site.housing = maxi(site.housing, 1)
   elif job.kind == "drainage": site.safety = mini(site.safety + 1, 2)
   elif job.kind == "services": site.services = 2
   completed += 1
   var line = "%s completed at %s." % [PROJECTS[job.kind].name, site.name]
   just_finished.append(line)
   history.append(line)
   city.celebrate(job.site)
 ongoing = ongoing.filter(func(job): return int(job.remaining) > 0)
 if not just_finished.is_empty(): summary = " ".join(just_finished)
 if turn == 3:
  phase = "storm"
  summary = "The forecast is now a warning. Choose which neighborhood emergency crews cover."
  _refresh()
  _show_lines([{"who":"Leela", "text":"The next storm is here. Choose Harbor or Hillcrest for emergency cover. The drainage you completed will protect individual locations."}])
 elif turn == 6:
  phase = "ending"
  _refresh()
  _epilogue()
 else:
  _enter_turn(turn + 1)

func _enter_turn(value: int):
 turn = value
 slots = 2
 if turn == 5:
  funds += 3
  history.append("An emergency grant added 3 funds.")
 _refresh()
 _briefing()

func _storm(protected: String):
 if phase != "storm": return
 var damaged: Array = []
 for site in sites:
  if site.area != protected and int(site.safety) == 0:
   if int(site.housing) > 0 or int(site.services) > 0: damaged.append(site.name)
   site.housing = maxi(site.housing - 1, 0)
   site.services = maxi(site.services - 1, 0)
 flags["storm"] = true
 flags["storm_cover"] = protected
 summary = "Emergency crews covered %s. " % protected + ("Damage reported at " + ", ".join(damaged) + "." if not damaged.is_empty() else "No additional loss of completed capacity was recorded.")
 history.append(summary)
 phase = "play"
 _enter_turn(4)

func _briefing():
 if phase != "play": return
 var chapter = story.chapters[turn - 1]
 _show_lines([{"who":chapter.who, "text":chapter.text}, {"who":"City notebook", "text":chapter.objective}])

func _talk(who: String):
 if phase != "play": return
 met[who] = true
 var person = story.residents[who]
 var site = sites[int(person.site)]
 var text_value = person.base
 if (who == "Mira" and int(site.housing) >= 2) or (who != "Mira" and int(site.services) >= 2): text_value = person.improved
 elif flags.has("storm"): text_value = person.after_storm
 elif int(site.housing) >= 1 and who == "Mira": text_value = person.shelter
 _show_lines([{"who":who, "text":text_value}])

func _easter():
 var content = story.easter
 var text_value = content.later if flags.has("umbrella") and turn >= 4 else content.first
 flags["umbrella"] = true
 _show_lines([{"who":content.title, "text":text_value}])

func _show_lines(lines: Array):
 dialogue_lines = lines
 dialogue_index = 0
 _show_current_line()

func _show_current_line():
 var line = dialogue_lines[dialogue_index]
 _dialogue_content(str(line.who), str(line.text))
 _action("Next  →" if dialogue_index + 1 < dialogue_lines.size() else "Back to the city", _next_line, dialogue_actions)

func _next_line():
 dialogue_index += 1
 if dialogue_index < dialogue_lines.size(): _show_current_line()
 else: _close_dialogue()

func _dialogue_content(who: String, text_value: String):
 _clear(dialogue_actions)
 dialogue_speaker.text = who
 dialogue_text.text = text_value
 dialogue_portrait.texture = null
 dialogue_portrait.visible = story.residents.has(who)
 if story.residents.has(who):
  dialogue_speaker.text += "  ·  " + story.residents[who].role
  dialogue_portrait.texture = load("res://assets/characters/" + story.residents[who].tile)
 dialogue.visible = true
 city.interactive = false
 advance_button.disabled = true
 for child in actions.get_children():
  if child is Button: child.disabled = true

func _close_dialogue():
 dialogue.visible = false
 advance_button.disabled = false
 city.interactive = phase == "play"
 _refresh()

func _event(kind: String):
 var event_data = story[kind]
 _dialogue_content(event_data.title, event_data.text)
 if kind == "claim":
  var critical := 0
  for site in sites:
   if int(site.housing) == 0 or int(site.services) == 0: critical += 1
  dialogue_text.text += " Your report still lists %s location(s) with critical needs." % critical
 for index in event_data.options.size():
  var b = _action(event_data.options[index], _choose_event.bind(kind, index), dialogue_actions)
  if kind == "relief" and index < 2: b.disabled = funds < (2 if index == 0 else 3)

func _choose_event(kind: String, choice: int):
 if kind == "relief" and choice < 2 and funds < (2 if choice == 0 else 3): return
 flags[kind] = true
 if kind == "claim":
  claim_corrected = choice == 0
  history.append("Published the actual recovery report." if claim_corrected else "Left the campaign's complete-recovery claim online.")
  summary = history.back()
  _close_dialogue()
  _refresh()
 elif kind == "relief":
  relief_answer = ["targeted", "broad", "projects"][choice]
  if choice == 0:
   funds -= 2
   for site in sites:
    if site.area == "Harbor": site.housing = maxi(site.housing, 1)
   summary = "Targeted emergency shelter support reached displaced Harbor households. It does not replace permanent housing."
  elif choice == 1:
   funds -= 3
   for site in sites: site.services = maxi(site.services, 1)
   summary = "A broader emergency package restored some basic access across both neighborhoods. Full services still need work."
  else: summary = "The grant remains available for projects. Immediate relief needs remain on the report."
  history.append(summary)
  _close_dialogue()
  _refresh()
 else:
  campaign_answer = ["record", "priorities", "overpromise"][choice]
  history.append("Debate response: " + campaign_answer + ".")
  var line = "The moderator checks the record: %s projects completed, %s still underway. The city will judge delivery as well as your words." % [completed, ongoing.size()]
  if choice == 2: line = "The moderator asks for a credible timeline. Some projects are still unfinished; promising immediate completion doesn't change them."
  _refresh()
  _show_lines([{"who":"Debate moderator", "text":line}])

func _result() -> Dictionary:
 var support: Array = []
 for area in ["Harbor", "Hillcrest"]:
  var current := 0
  var initial := 0
  for index in sites.size():
   if sites[index].area == area:
    current += int(sites[index].housing) + int(sites[index].services) + int(sites[index].safety)
    initial += int(DATA[index].housing) + int(DATA[index].services) + int(DATA[index].safety)
  var communication = 2.0 if claim_corrected else -4.0
  if campaign_answer == "overpromise": communication -= 3.0
  var voice = 1.0 if met.has("Mira" if area == "Harbor" else "Leela") else 0.0
  support.append(clampf(34.0 + float(current - initial) * 3.4 + float(current) * 0.55 + communication + voice, 12, 87))
 return {"won":(support[0] + support[1]) / 2.0 > 50, "harbor":roundi(support[0]), "hillcrest":roundi(support[1])}

func _epilogue():
 var result = _result()
 var text_value = "You won another term. People still waiting need more than a victory speech." if result.won else "You lost the election. The projects and relationships built during your term do not disappear."
 var lines: Array = [{"who":"Election night", "text":text_value}]
 for who in ["Mira", "Arun", "Leela", "Samir"]:
  var person = story.residents[who]
  var site = sites[int(person.site)]
  var good = int(site.housing) >= 1 if who == "Mira" else int(site.services) >= 2
  lines.append({"who":who, "text":person.ending_good if good else person.ending_bad})
 lines.append({"who":"The next morning", "text":"The city is still here. So are the people who ask questions, organize help and decide who should lead. Recovery continues."})
 _show_lines(lines)

func _review():
 _show_lines([{"who":"City record", "text":"\n".join(history.slice(maxi(0, history.size() - 4)))}])
