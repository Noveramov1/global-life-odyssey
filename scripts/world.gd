extends Node3D

## First visual foundation for Global Life Odyssey.
## This is a simple performance-conscious blockout, not the finished city.

func _ready() -> void:
	_create_ground()
	_create_sun()
	_create_camera()


func _create_ground() -> void:
	var ground := MeshInstance3D.new()
	ground.name = "Ground"
	var plane := PlaneMesh.new()
	plane.size = Vector2(40.0, 40.0)
	ground.mesh = plane

	var material := StandardMaterial3D.new()
	material.albedo_color = Color(0.24, 0.31, 0.30)
	material.roughness = 1.0
	ground.material_override = material
	add_child(ground)


func _create_sun() -> void:
	var sun := DirectionalLight3D.new()
	sun.name = "Sun"
	sun.rotation_degrees = Vector3(-55.0, -25.0, 0.0)
	sun.light_energy = 1.2
	add_child(sun)


func _create_camera() -> void:
	var camera := Camera3D.new()
	camera.name = "PrototypeCamera"
	camera.position = Vector3(12.0, 10.0, 12.0)
	camera.fov = 65.0
	camera.current = true
	add_child(camera)
	camera.look_at(Vector3.ZERO, Vector3.UP)
