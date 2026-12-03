extends Control
# AI-authored visual prototype and code. Not a submission-ready art asset.
const DATA = [
 {"name":"Harbor Homes","area":"Harbor","housing":0,"services":1,"safety":0,"description":"Mira's neighbors are still living in temporary shelter."},
 {"name":"Market Street","area":"Harbor","housing":1,"services":0,"safety":0,"description":"Arun's shop needs workers and a working bus route."},
 {"name":"School & Shelter","area":"Harbor","housing":0,"services":0,"safety":1,"description":"Families need shelter while Samir's students need classes."},
 {"name":"Hillcrest Homes","area":"Hillcrest","housing":2,"services":1,"safety":1,"description":"Homes survived, but the district shares the city's services."},
 {"name":"City Clinic","area":"Hillcrest","housing":1,"services":0,"safety":1,"description":"The clinic needs supplies and reliable access."},
 {"name":"Bus Station","area":"Hillcrest","housing":1,"services":0,"safety":1,"description":"The city relies on this route for work, school and care."}
]
const PROJECTS = {
 "repair":{"name":"Repair local housing","cost":3,"time":2,"stat":"housing"},
 "shelter":{"name":"Provide shelter","cost":2,"time":1,"stat":"housing"},
 "drainage":{"name":"Improve drainage","cost":3,"time":2,"stat":"safety"},
 "services":{"name":"Restore services","cost":2,"time":1,"stat":"services"}
}
const POSITIONS = [Vector2(390, 196), Vector2(525, 253), Vector2(255, 253), Vector2(660, 196), Vector2(795, 253), Vector2(390, 310)]
const BUILDINGS = [preload("res://assets/kenney/buildingTiles_014.png"), preload("res://assets/kenney/buildingTiles_018.png"), preload("res://assets/kenney/buildingTiles_032.png"), preload("res://assets/kenney/buildingTiles_037.png"), preload("res://assets/kenney/buildingTiles_041.png"), preload("res://assets/kenney/buildingTiles_123.png")]
const GROUND = preload("res://assets/kenney/cityTiles_066.png")
const TREE = preload("res://assets/kenney/cityTiles_067.png")
const PARK = preload("res://assets/kenney/cityTiles_054.png")
const ROAD = preload("res://assets/kenney/cityTiles_073.png")
const WATER = preload("res://assets/kenney/cityTiles_001.png")
var sites = []
var ongoing = []
var selected := 0
var turn := 1
var funds := 14
var slots := 2
var phase := "intro"
var claim_corrected := false
var summary := "Choose a building to meet its community and start work."
var animation_time := 0.0
var ui: Control
var heading: Label
var status: Label
var details: Label
var notice: Label
var actions: VBoxContainer
var advance_button: Button

func _ready():
 set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
 mouse_filter = Control.MOUSE_FILTER_STOP
 _setup_ui()
 _refresh()

func _process(delta):
 animation_time += delta
 if phase == "play": queue_redraw()

func _setup_ui():
 ui = Control.new()
 ui.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
 ui.mouse_filter = Control.MOUSE_FILTER_IGNORE
 add_child(ui)
 var top = PanelContainer.new()
 top.position = Vector2(16, 12)
 top.size = Vector2(1248, 70)
 ui.add_child(top)
 var line = HBoxContainer.new()
 top.add_child(line)
 heading = Label.new()
 heading.text = "  SUNDAR BAY  ·  AFTER THE WATER"
 heading.add_theme_font_size_override("font_size", 23)
 heading.size_flags_horizontal = Control.SIZE_EXPAND_FILL
 line.add_child(heading)
 status = Label.new()
 status.add_theme_font_size_override("font_size", 18)
 line.add_child(status)
 advance_button = Button.new()
 advance_button.text = "Next turn  →"
 advance_button.custom_minimum_size = Vector2(160, 54)
 advance_button.pressed.connect(_advance)
 line.add_child(advance_button)
 var side = PanelContainer.new()
 side.position = Vector2(980, 105)
 side.size = Vector2(282, 580)
 ui.add_child(side)
 var col = VBoxContainer.new()
 col.add_theme_constant_override("separation", 9)
 side.add_child(col)
 details = Label.new()
 details.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 details.custom_minimum_size = Vector2(258, 180)
 details.add_theme_font_size_override("font_size", 17)
 col.add_child(details)
 actions = VBoxContainer.new()
 actions.add_theme_constant_override("separation", 8)
 col.add_child(actions)
 notice = Label.new()
 notice.position = Vector2(34, 660)
 notice.size = Vector2(920, 45)
 notice.add_theme_font_size_override("font_size", 17)
 notice.add_theme_color_override("font_color", Color("243d3b"))
 notice.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 ui.add_child(notice)

func _begin():
 sites = DATA.duplicate(true)
 ongoing = []
 selected = 0
 turn = 1
 funds = 14
 slots = 2
 phase = "play"
 claim_corrected = false
 summary = "Click a building. Choose where to spend the city's resources."
 _refresh()

func _refresh():
 for child in actions.get_children():
  child.queue_free()
 advance_button.visible = phase == "play"
 status.text = "FUNDS %s     WORK %s/2     TURN %s/6     " % [funds, slots, turn]
 notice.text = summary
 if phase == "intro":
  details.text = "THE WATER WENT DOWN.\nTHE WORK DIDN'T.\n\nA city needs a plan. Choose where to rebuild, listen to neighbors and prepare for the next storm."
  _button("Enter Sundar Bay", _begin)
 elif phase == "play":
  var site = sites[selected]
  var resident_update = site.description
  if selected == 0 and site.housing == 2:
   resident_update = "Mira: The repairs are done. My neighbors finally have space to plan ahead."
  elif selected == 2 and site.services == 2:
   resident_update = "Samir: Children can learn again while the city works on housing."
  details.text = "%s\n%s\n\n%s\n\nHousing: %s\nServices: %s\nProtection: %s" % [site.name, site.area, resident_update, _condition(site.housing), _condition(site.services), _condition(site.safety)]
  for key in PROJECTS:
   var p = PROJECTS[key]
   var b = _button("%s  ·  %s funds  ·  %s turn%s" % [p.name, p.cost, p.time, "s" if p.time > 1 else ""], _build.bind(key))
   b.disabled = funds < p.cost or slots < 1 or _pending(selected, key) or int(site[p.stat]) >= 2
  for job in ongoing:
   if job.site == selected:
    var job_label = Label.new()
    job_label.text = "%s: %s turn(s) left" % [PROJECTS[job.kind].name, job.remaining]
    actions.add_child(job_label)
 elif phase == "storm":
  details.text = "STORM WARNING\n\nThe storm is here. Drainage protects the locations where it has been completed. Emergency crews can cover one neighborhood."
  _button("Protect Harbor", _storm.bind("Harbor"))
  _button("Protect Hillcrest", _storm.bind("Hillcrest"))
 elif phase == "campaign":
  details.text = "CAMPAIGN SEASON\n\nA campaign post claims recovery is complete. Residents are still asking for help. The opposition asks you to explain."
  _button("Correct the claim", _campaign.bind(true))
  _button("Leave the claim up", _campaign.bind(false))
 elif phase == "ending":
  var total := 0
  for s in sites:
   total += s.housing + s.services + s.safety
  var won = total + (1 if claim_corrected else 0) >= 19
  details.text = ("RE-ELECTED" if won else "ELECTION LOST") + "\n\nYour term changed the city, but some work remains. The result is a simple placeholder model, not a realistic election simulation."
  _button("Play again", _begin)
 queue_redraw()

func _button(text_value: String, callback: Callable) -> Button:
 var button = Button.new()
 button.text = text_value
 button.custom_minimum_size = Vector2(250, 45)
 button.pressed.connect(callback)
 actions.add_child(button)
 return button

func _condition(value: int) -> String:
 return ["critical", "limited", "improved"][clampi(value, 0, 2)]

func _pending(index: int, kind: String) -> bool:
 for job in ongoing:
  if job.site == index and job.kind == kind:
   return true
 return false

func _build(kind: String):
 var p = PROJECTS[kind]
 if phase != "play" or funds < p.cost or slots <= 0 or _pending(selected, kind) or sites[selected][p.stat] >= 2:
  return
 funds -= p.cost
 slots -= 1
 ongoing.append({"kind":kind, "site":selected, "remaining":p.time})
 summary = "%s started at %s." % [p.name, sites[selected].name]
 _refresh()

func _advance():
 if phase != "play": return
 for job in ongoing:
  job.remaining -= 1
 var finished = ongoing.filter(func(job): return job.remaining <= 0)
 for job in finished:
  var site = sites[job.site]
  var kind = job.kind
  if kind == "repair": site.housing = 2
  elif kind == "shelter": site.housing = maxi(site.housing, 1)
  elif kind == "drainage": site.safety = mini(site.safety + 1, 2)
  elif kind == "services": site.services = 2
  summary = "%s finished at %s." % [PROJECTS[kind].name, site.name]
 ongoing = ongoing.filter(func(job): return job.remaining > 0)
 if turn == 3:
  phase = "storm"
 elif turn == 5:
  phase = "campaign"
 elif turn == 6:
  phase = "ending"
 else:
  turn += 1
  slots = 2
  if turn == 5:
   funds += 3
   summary = "A recovery grant added 3 funds."
 _refresh()

func _storm(protected: String):
 for site in sites:
  if site.area != protected and site.safety == 0:
   site.housing = maxi(site.housing - 1, 0)
   site.services = maxi(site.services - 1, 0)
 turn = 4
 slots = 2
 phase = "play"
 summary = "The storm has passed. Help Sundar Bay bounce back."
 _refresh()

func _campaign(corrected: bool):
 claim_corrected = corrected
 turn = 6
 slots = 2
 phase = "play"
 summary = "Election ahead. Finish your last recovery projects."
 _refresh()

func _gui_input(event):
 if phase != "play": return
 if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
  for i in POSITIONS.size():
   if Rect2(POSITIONS[i] - Vector2(67, 65), Vector2(134, 108)).has_point(event.position):
    selected = i
    summary = "Inspecting %s. Choose a project." % sites[i].name
    _refresh()
    return

func _draw():
 # Background shapes are temporary UI geometry. Building and terrain sprites are Kenney CC0.
 draw_rect(Rect2(0,0,1280,720), Color("91c9c2"))
 draw_rect(Rect2(0,500,980,220), Color("65b4c0"))
 draw_circle(Vector2(150, 160), 90, Color("aadac7"))
 draw_circle(Vector2(820, 120), 130, Color("abd9be"))
 var origin = Vector2(390, 139)
 var building_cells = [Vector2i(1,1), Vector2i(3,1), Vector2i(1,3), Vector2i(3,-1), Vector2i(5,-1), Vector2i(3,3)]
 for row in range(-1, 6):
  for col in range(0, 7):
   var pos = origin + Vector2((col-row)*67.5, (col+row)*28.5)
   if pos.x < 70 or pos.x > 900 or pos.y < 110 or pos.y > 530: continue
   var cell = Vector2i(col,row)
   var tile = GROUND
   if row == 2 or col == 2: tile = ROAD
   elif (col*7 + row*5) % 9 == 0: tile = TREE
   elif (col*3 + row*7) % 13 == 0: tile = PARK
   elif row == 5 and col > 4: tile = WATER
   draw_texture_rect(tile, Rect2(pos.x-67, pos.y-57, 134, 115), false)
   var index = building_cells.find(cell)
   if index >= 0:
    var tint = Color.WHITE
    if phase != "intro" and not sites.is_empty() and sites[index].housing < 2:
     tint = Color(0.75,0.76,0.75)
    if phase == "play" and selected == index:
     draw_circle(pos + Vector2(0,12), 58 + 3 * sin(animation_time * 3), Color(1,0.83,0.38,0.55))
    draw_texture_rect(BUILDINGS[index], Rect2(pos.x-67,pos.y-89,134,129), false, tint)
    if phase != "intro" and not sites.is_empty():
     draw_string(ThemeDB.fallback_font, pos+Vector2(-66,57), sites[index].name, HORIZONTAL_ALIGNMENT_CENTER, 132, 13, Color("173d39"))
     for job in ongoing:
      if job.site == index:
       draw_circle(pos+Vector2(44,-45), 14, Color("f5b953"))
       draw_string(ThemeDB.fallback_font, pos+Vector2(37,-39), str(job.remaining), HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color("173d39"))
