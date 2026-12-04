class_name NativePetPresentation
extends PetPresentation

# PetActor is positioned at its interaction height, above the model's feet.
const FLOOR_OFFSET := -0.9

var model: MomoVoxelModel
var heart_texture: Texture2D
var stroking := false
var joyful := false
var affection := 0.0
var clock := 0.0
var greeting_remaining := 0.0
var heart_clock := 0.0

func _ready() -> void:
    model = MomoVoxelModel.new()
    model.name = "MomoVoxelModel"
    model.position.y = FLOOR_OFFSET
    add_child(model)
    heart_texture = SpriteFactory.heart()

func _process(delta: float) -> void:
    clock += delta
    greeting_remaining = maxf(0.0, greeting_remaining - delta)
    var lift := 0.0
    var turn := 0.0
    var nod := sin(clock * 1.8) * 0.035
    var tilt := sin(clock * 2.0) * (0.025 + affection * 0.04)
    var left_arm_angle := -0.07
    var right_arm_angle := 0.07
    var leg_swing := 0.0
    if joyful:
        var beat := sin(clock * 10.0)
        lift = absf(beat) * 0.28
        turn = beat * 0.16
        tilt = beat * 0.09
        left_arm_angle = -1.75 - beat * 0.25
        right_arm_angle = 1.75 - beat * 0.25
        leg_swing = beat * 0.12
        heart_clock -= delta
        if heart_clock <= 0.0:
            _heart()
            heart_clock = 0.18
    elif stroking:
        nod = 0.22 + sin(clock * 6.0) * 0.10
        tilt = 0.11
    elif greeting_remaining > 0.0:
        right_arm_angle = 2.0 + sin((1.2 - greeting_remaining) * 15.0) * 0.24
        tilt = -0.10
    var blend := 1.0 - exp(-18.0 * delta)
    model.position.y = lerpf(model.position.y, FLOOR_OFFSET + lift, blend)
    model.rotation.y = lerpf(model.rotation.y, turn, blend)
    model.head.rotation.x = lerpf(model.head.rotation.x, nod, blend)
    model.head.rotation.z = lerpf(model.head.rotation.z, tilt, blend)
    model.left_arm.rotation.z = lerpf(model.left_arm.rotation.z, left_arm_angle, blend)
    model.right_arm.rotation.z = lerpf(model.right_arm.rotation.z, right_arm_angle, blend)
    model.left_leg.rotation.x = lerpf(model.left_leg.rotation.x, leg_swing, blend)
    model.right_leg.rotation.x = lerpf(model.right_leg.rotation.x, -leg_swing, blend)

func set_stroking(active: bool) -> void:
    stroking = active

func set_affection(normalized: float) -> void:
    affection = normalized

func play_celebration() -> void:
    joyful = true
    heart_clock = 0.0

func finish_celebration() -> void:
    joyful = false

func play_greeting() -> void:
    greeting_remaining = 1.2

func _heart() -> void:
    var particle := Sprite3D.new()
    particle.texture = heart_texture
    particle.pixel_size = 0.005
    particle.billboard = BaseMaterial3D.BILLBOARD_ENABLED
    particle.position = Vector3(randf_range(-0.65, 0.65), 0.94, 0.2)
    particle.modulate.a = 0.85
    add_child(particle)
    var tween := create_tween().set_parallel(true)
    tween.tween_property(particle, "position:y", particle.position.y + 0.9, 1.1).set_trans(Tween.TRANS_SINE)
    tween.tween_property(particle, "modulate:a", 0.0, 1.1)
    tween.chain().tween_callback(particle.queue_free)
