extends Sprite
#variavel que vai pegar a posição do mouse
var m_pos
#variavel para velocidade do personagem
var speed = 100

func _ready():
	set_process(true)
	set_fixed_process(true)
	pass
func _process(delta):
	#variavel pega a posição do mouse
	m_pos = get_global_mouse_pos()
	look_at(m_pos)
func _fixed_process(delta):
	var u = Input.is_action_pressed("up")
	var d = Input.is_action_pressed("down")
	var l = Input.is_action_pressed("left")
	var r = Input.is_action_pressed("right")
	if u:
		mov_direction.y = -speed
	if d:
		mov_direction.y = speed
	if l:
		mov_direction.x = -speed
	if r:
		mov_direction.x = speed
	