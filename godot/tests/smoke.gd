extends SceneTree
func _initialize():
 call_deferred("run_checks")
func run_checks():
 var game = load("res://scenes/main.tscn").instantiate()
 root.add_child(game)
 game._begin()
 assert(game.phase == "play" and game.funds == 14)
 for i in range(6):
  var click = InputEventMouseButton.new()
  click.button_index = MOUSE_BUTTON_LEFT
  click.pressed = true
  click.position = game.POSITIONS[i]
  game._gui_input(click)
  assert(game.selected == i)
 game.selected = 0
 game._build("repair")
 assert(game.funds == 11 and game.ongoing.size() == 1)
 game._advance()
 game._advance()
 assert(game.sites[0].housing == 2)
 game._advance()
 assert(game.phase == "storm")
 game._storm("Harbor")
 assert(game.turn == 4 and game.phase == "play")
 game._advance()
 game._advance()
 assert(game.phase == "campaign")
 game._campaign(true)
 game._advance()
 assert(game.phase == "ending")
 print("PASS: opening, projects, storm, recovery, campaign and ending")
 quit()
