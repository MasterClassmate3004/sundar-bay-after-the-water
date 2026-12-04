extends Node2D
## City presentation. Art references are in data/assets.json; story owns no drawing code.
signal site_selected(index: int)
signal resident_selected(who: String)
signal notice_selected

const TILE_WIDTH := 110.0
const STEP := Vector2(55, 27.5)
const ORIGIN := Vector2(415, 139)
const CELLS := [Vector2i(1, 4), Vector2i(3, 3), Vector2i(4, 5), Vector2i(5, 1), Vector2i(6, 3), Vector2i(7, 4)]
const BUILDING_KEYS := ["homes", "shop", "school", "hillcrest", "clinic", "station"]
const UPDATED_KEYS := ["homes_repaired", "shop_repaired", "school_repaired", "hillcrest", "clinic_repaired", "station"]
var sites: Array = []
var jobs: Array = []
var residents: Dictionary = {}
var textures: Dictionary = {}
var people_textures: Dictionary = {}
var selected := 0
var phase := "intro"
var turn := 1
var interactive := false
var elapsed := 0.0
var hover := -1
var flash: Dictionary = {}
var font := ThemeDB.fallback_font

func _ready():
 var catalog = JSON.parse_string(FileAccess.get_file_as_string("res://data/assets.json"))
 for key in catalog:
  textures[key] = load(catalog[key])
 for who in residents:
  var frames: Array = []
  for file in residents[who].frames:
   frames.append(load("res://assets/characters/" + file))
  people_textures[who] = frames

func set_snapshot(city: Array, projects: Array, index: int, current_phase: String, current_turn: int):
 sites = city
 jobs = projects
 selected = index
 phase = current_phase
 turn = current_turn
 queue_redraw()

func site_position(index: int) -> Vector2:
 return cell_position(CELLS[index])

func cell_position(cell: Vector2i) -> Vector2:
 return ORIGIN + Vector2((cell.x - cell.y) * STEP.x, (cell.x + cell.y) * STEP.y)

func resident_position(who: String) -> Vector2:
 return site_position(int(residents[who].site)) + Vector2(-35, 37) + Vector2(sin(elapsed * 0.7 + float(residents[who].site)) * 6, 0)

func _process(delta):
 elapsed += delta
 for key in flash.keys():
  flash[key] -= delta
  if flash[key] <= 0: flash.erase(key)
 queue_redraw()

func celebrate(index: int):
 flash[index] = 1.8

func _unhandled_input(event):
 if not interactive: return
 var mouse = get_local_mouse_position()
 if event is InputEventMouseMotion:
  hover = -1
  for index in CELLS.size():
   if _hit_box(index).has_point(mouse): hover = index
 if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
  for who in residents:
   if resident_position(who).distance_to(mouse) < 23:
    resident_selected.emit(who)
    get_viewport().set_input_as_handled()
    return
  if mouse.distance_to(Vector2(185, 459)) < 23:
   notice_selected.emit()
   get_viewport().set_input_as_handled()
   return
  for index in range(CELLS.size() - 1, -1, -1):
   if _hit_box(index).has_point(mouse):
    site_selected.emit(index)
    get_viewport().set_input_as_handled()
    return

func _hit_box(index: int) -> Rect2:
 return Rect2(site_position(index) - Vector2(52, 40), Vector2(104, 100))

func _draw_asset(key: String, position: Vector2, tint := Color.WHITE):
 if not textures.has(key): return
 var tex: Texture2D = textures[key]
 var height = tex.get_height() * TILE_WIDTH / tex.get_width()
 draw_texture_rect(tex, Rect2(position + Vector2(-55, 66 - height), Vector2(TILE_WIDTH, height)), false, tint)

func _draw():
 draw_rect(Rect2(0, 0, 1280, 800), Color("b8dce0"))
 # Calm moving wave lines keep the city alive between decisions.
 for row in range(11):
  for col in range(11):
   var x = float(col * 95 + 18) + sin(elapsed * 0.35 + row) * 7
   var y = float(row * 49 + 104)
   draw_line(Vector2(x, y), Vector2(x + 17, y), Color(0.88, 0.97, 0.96, 0.28), 2, true)
 if textures.is_empty(): return
 for depth in range(15):
  for row in range(7):
   var col = depth - row
   if col < 0 or col > 7: continue
   var cell = Vector2i(col, row)
   var pos = cell_position(cell)
   var index = CELLS.find(cell)
   var key := "ground"
   if row == 2 or col == 2: key = "road"
   if row == 2 and col == 2: key = "crossing"
   if index < 0 and row != 2 and col != 2:
    if (col * 3 + row * 5) % 9 == 0: key = "trees"
    elif (col * 5 + row) % 11 == 0: key = "park"
    elif (col + row * 4) % 13 == 0: key = "lamp"
   if row == 6 and col < 2: key = "water"
   var tint := Color.WHITE
   if index >= 0:
    key = BUILDING_KEYS[index]
    if not sites.is_empty():
     var improved = int(sites[index].housing) >= 2 if index in [0, 3] else int(sites[index].services) >= 2
     if improved: key = UPDATED_KEYS[index]
     elif int(sites[index].housing) == 0 or int(sites[index].services) == 0: tint = Color("a5b9b9")
    if selected == index and phase == "play":
     var diamond = PackedVector2Array([pos + Vector2(-58, 26), pos + Vector2(0, -4), pos + Vector2(58, 26), pos + Vector2(0, 56)])
     draw_colored_polygon(diamond, Color("ffc75d"))
   _draw_asset(key, pos, tint)
   if index >= 0:
    if hover == index and phase == "play": draw_arc(pos + Vector2(0, 26), 46, 0, TAU, 32, Color("fff1bb"), 3, true)
    for job in jobs:
     if int(job.site) == index:
      var center = pos + Vector2(36, -19)
      draw_circle(center, 12, Color("f6bd60"))
      draw_string(font, center + Vector2(-4, 5), str(job.remaining), HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color("234a45"))
    if flash.has(index):
     var radius = (1.8 - float(flash[index])) * 29 + 8
     draw_arc(pos + Vector2(0, 14), radius, 0, TAU, 32, Color(1, 0.92, 0.58, float(flash[index]) / 1.8), 3, true)
 for index in CELLS.size():
  var pos = site_position(index)
  var text = str(sites[index].name) if not sites.is_empty() else ""
  if text != "":
   draw_string_outline(font, pos + Vector2(-72, 80), text, HORIZONTAL_ALIGNMENT_CENTER, 144, 14, 5, Color("e9eee4"))
   draw_string(font, pos + Vector2(-72, 80), text, HORIZONTAL_ALIGNMENT_CENTER, 144, 14, Color("244b43"))
 for who in people_textures:
  var pos = resident_position(who)
  var frames: Array = people_textures[who]
  var frame = int(elapsed * 3) % frames.size()
  draw_set_transform(pos, 0, Vector2.ONE)
  draw_circle(Vector2(0, -3), 8, Color(0.12, 0.25, 0.24, 0.20))
  draw_texture_rect(frames[frame], Rect2(-13, -29, 26, 26), false)
  draw_circle(Vector2(11, -27), 7, Color("fff4d7"))
  draw_string(font, Vector2(8, -23), "!", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color("9b5636"))
  draw_set_transform(Vector2.ZERO)
 # Optional noticeboard; it hides no essential information.
 draw_rect(Rect2(170, 440, 30, 30), Color("8e6b4a"))
 draw_rect(Rect2(174, 443, 22, 21), Color("fff0c9"))
 draw_string(font, Vector2(179, 459), "?", HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color("795336"))
 draw_string(font, Vector2(91, 568), "HARBOR  /  LOW-LYING HOMES", HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color("426e6d"))
 draw_string(font, Vector2(557, 148), "HILLCREST  /  SHARED SERVICES", HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color("426e6d"))
 if phase == "storm":
  draw_rect(Rect2(0, 88, 958, 520), Color(0.12, 0.23, 0.31, 0.3))
  for i in range(65):
   var x = fmod(float(i * 97) + elapsed * 110, 950)
   var y = 95 + fmod(float(i * 53) + elapsed * 220, 500)
   draw_line(Vector2(x, y), Vector2(x - 7, y + 18), Color(0.86, 0.96, 1, 0.55), 1.5, true)
