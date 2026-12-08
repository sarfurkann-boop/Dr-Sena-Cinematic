extends Node3D
var money = 10000000
var built = false
var patient = ""
var step = 0
var teeth: Array[MeshInstance3D] = []
var status: Label
var actions: VBoxContainer
var cases = ["Çürük", "Diş taşı", "Kırık diş", "Diş eti sorunu", "Renklenme", "Kanal vakası"]
var names = ["Elif", "Deniz", "Mert", "Ece", "Ali", "Zeynep"]
func shape(pos: Vector3, scale_v: Vector3, color: Color, sphere=false) -> MeshInstance3D:
 var m = MeshInstance3D.new()
 if sphere:
  m.mesh = SphereMesh.new()
 else:
  m.mesh = BoxMesh.new()
 var mat = StandardMaterial3D.new()
 mat.albedo_color = color
 m.material_override = mat
 add_child(m)
 m.position = pos
 m.scale = scale_v
 return m
func _ready():
 var env = WorldEnvironment.new()
 env.environment = Environment.new()
 env.environment.background_mode = Environment.BG_COLOR
 env.environment.background_color = Color("f4e3df")
 env.environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
 env.environment.ambient_light_color = Color.WHITE
 env.environment.ambient_light_energy = 0.7
 add_child(env)
 var light = DirectionalLight3D.new()
 add_child(light)
 light.rotation_degrees = Vector3(-55,-25,0)
 light.shadow_enabled = true
 var cam = Camera3D.new()
 add_child(cam)
 cam.position = Vector3(0,4,8)
 cam.look_at(Vector3(0,1,0))
 cam.current = true
 shape(Vector3(0,-0.2,0),Vector3(14,0.4,14),Color("e6d8ce"))
 shape(Vector3(0,2,-4),Vector3(14,4,0.2),Color("efc9d0"))
 var ui = CanvasLayer.new()
 add_child(ui)
 actions = VBoxContainer.new()
 ui.add_child(actions)
 actions.position = Vector2(16,16)
 status = Label.new()
 actions.add_child(status)
 button("Kliniği kur (250.000 TL)", build_clinic)
 button("Yeni hasta", new_patient)
 button("Muayene / Tedavi", treat)
 button("Furkan'dan sürpriz", surprise)
 update_status("Kliniğini kur ve hasta kabul et.")
func button(label: String, callback: Callable):
 var b = Button.new()
 b.text = label
 b.custom_minimum_size = Vector2(240,48)
 actions.add_child(b)
 b.pressed.connect(callback)
func update_status(msg: String):
 status.text = "DR. SENA | %d TL\n%s" % [money,msg]
func build_clinic():
 if built: return
 built = true
 money -= 250000
 shape(Vector3(0,0.6,0),Vector3(1.8,0.6,3),Color("c88caa"))
 shape(Vector3(0,1.0,-0.8),Vector3(1.5,0.4,1.6),Color("f4b9cb"))
 shape(Vector3(2,0.8,-1),Vector3(1,1.6,1),Color.WHITE)
 update_status("Klinik hazır.")
func new_patient():
 if not built or patient != "": return
 patient = names.pick_random() + " — " + cases.pick_random()
 step = 0
 for t in teeth: t.queue_free()
 teeth.clear()
 for i in range(12):
  var angle = PI * float(i)/11.0
  var t = shape(Vector3(cos(angle)*1.1,1.8,sin(angle)*0.65),Vector3(0.24,0.35,0.28),Color("fff5dc"),true)
  teeth.append(t)
 teeth[randi_range(0,11)].material_override.albedo_color = Color("80563b")
 update_status(patient + " | Muayene bekliyor")
func treat():
 if patient == "": return
 step += 1
 if step == 1:
  update_status(patient + " | Teşhis tamamlandı")
 elif step == 2:
  for t in teeth: t.material_override.albedo_color = Color("fff5dc")
  update_status(patient + " | Müdahale tamamlandı")
 else:
  money += 2500
  patient = ""
  update_status("Hasta tamamlandı. +2500 TL")
func surprise():
 update_status("Furkan: Seninle gurur duyuyorum Sena! 🌹")
