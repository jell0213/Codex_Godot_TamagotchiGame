class_name MomoVoxelModel
extends Node3D
## A 49-cell-tall character, built in a shared grid with its feet at y = 0.

const CELL_SIZE := 0.04
const SKIN := Color("d79a73")
const SKIN_LIGHT := Color("e9ae86")
const SKIN_SHADE := Color("b97656")
const HAIR := Color("312623")
const HAIR_LIGHT := Color("4b3730")
const STUBBLE := Color("916650")
const JACKET := Color("49726e")
const JACKET_LIGHT := Color("668d83")
const JACKET_DARK := Color("304e4e")
const SHIRT := Color("eee4ce")
const PANTS := Color("374653")
const PANTS_LIGHT := Color("4e606c")
const PANTS_DARK := Color("2b3741")
const BOOT := Color("45332c")
const SOLE := Color("302824")
const BRASS := Color("c49a65")
const FACE_NORMALS := [
    Vector3i.RIGHT, Vector3i.LEFT, Vector3i.UP,
    Vector3i.DOWN, Vector3i.BACK, Vector3i.FORWARD,
]

var head: MeshInstance3D
var left_arm: MeshInstance3D
var right_arm: MeshInstance3D
var left_leg: MeshInstance3D
var right_leg: MeshInstance3D
var voxel_count := 0
var material := StandardMaterial3D.new()

func _ready() -> void:
    material.vertex_color_use_as_albedo = true
    material.vertex_color_is_srgb = true
    material.roughness = 0.95
    _add_part("Torso", _torso(), Vector3i.ZERO)
    head = _add_part("Head", _head(), Vector3i(0, 36, 0))
    left_arm = _add_part("LeftArm", _arm(-1), Vector3i(-9, 32, 0))
    right_arm = _add_part("RightArm", _arm(1), Vector3i(9, 32, 0))
    left_leg = _add_part("LeftLeg", _leg(-1), Vector3i(-4, 19, 0))
    right_leg = _add_part("RightLeg", _leg(1), Vector3i(4, 19, 0))

func _head() -> Dictionary[Vector3i, Color]:
    var cells: Dictionary[Vector3i, Color] = {}
    _box(cells, Vector3i(-6, 37, -4), Vector3i(5, 46, 3), SKIN)
    _box(cells, Vector3i(-5, 36, -3), Vector3i(4, 44, 4), SKIN)
    # Stepped cheekbones, jaw and ears.
    _box(cells, Vector3i(-5, 36, 1), Vector3i(4, 37, 4), SKIN_SHADE)
    _box(cells, Vector3i(-4, 37, 4), Vector3i(3, 38, 4), STUBBLE)
    _box(cells, Vector3i(-5, 38, 4), Vector3i(-5, 40, 4), STUBBLE)
    _box(cells, Vector3i(4, 38, 4), Vector3i(4, 40, 4), STUBBLE)
    for x: int in [-7, 6]:
        _box(cells, Vector3i(x, 40, 0), Vector3i(x, 42, 2), SKIN_LIGHT)
        cells[Vector3i(x, 41, 2)] = SKIN_SHADE
    # Brows and eyes sit on the face plane; the nose projects forward.
    for x: int in [-4, 1]:
        _box(cells, Vector3i(x, 44, 4), Vector3i(x + 2, 44, 4), HAIR_LIGHT)
        _box(cells, Vector3i(x, 42, 4), Vector3i(x + 2, 42, 4), SHIRT)
    cells[Vector3i(-3, 42, 4)] = HAIR
    cells[Vector3i(2, 42, 4)] = HAIR
    _box(cells, Vector3i(-1, 40, 5), Vector3i(0, 42, 5), SKIN_LIGHT)
    _box(cells, Vector3i(-1, 40, 6), Vector3i(0, 40, 6), SKIN_SHADE)
    _box(cells, Vector3i(-2, 38, 4), Vector3i(1, 38, 4), Color("613f36"))
    cells[Vector3i(-3, 39, 4)] = SKIN_SHADE
    cells[Vector3i(2, 39, 4)] = SKIN_SHADE
    # Short back and sides with a raised, stepped side part.
    _box(cells, Vector3i(-6, 42, -4), Vector3i(5, 46, -3), HAIR)
    _box(cells, Vector3i(-6, 44, -3), Vector3i(-6, 46, 2), HAIR)
    _box(cells, Vector3i(5, 43, -3), Vector3i(5, 46, 2), HAIR)
    _box(cells, Vector3i(-6, 46, -4), Vector3i(5, 47, 3), HAIR)
    _box(cells, Vector3i(-5, 48, -3), Vector3i(4, 48, 2), HAIR)
    _box(cells, Vector3i(-5, 45, 4), Vector3i(0, 47, 4), HAIR)
    _box(cells, Vector3i(1, 46, 4), Vector3i(4, 47, 4), HAIR)
    _box(cells, Vector3i(-5, 44, 3), Vector3i(-4, 45, 4), HAIR)
    _box(cells, Vector3i(-3, 47, 4), Vector3i(0, 47, 4), HAIR_LIGHT)
    _box(cells, Vector3i(-4, 48, 0), Vector3i(0, 48, 0), HAIR_LIGHT)
    _box(cells, Vector3i(-1, 48, 1), Vector3i(3, 48, 1), HAIR_LIGHT)
    return cells

func _torso() -> Dictionary[Vector3i, Color]:
    var cells: Dictionary[Vector3i, Color] = {}
    _box(cells, Vector3i(-7, 20, -4), Vector3i(6, 23, 3), JACKET)
    # The hem covers the leg pivots with enough clearance for the dance pose.
    _box(cells, Vector3i(-8, 18, -4), Vector3i(7, 19, 4), JACKET_DARK)
    _box(cells, Vector3i(-9, 24, -4), Vector3i(8, 32, 3), JACKET)
    _box(cells, Vector3i(-8, 33, -3), Vector3i(7, 34, 3), JACKET_LIGHT)
    _box(cells, Vector3i(-3, 35, -2), Vector3i(2, 36, 2), SKIN_SHADE)
    # Open collar, shirt, raised pocket flaps and metal buttons.
    _box(cells, Vector3i(-2, 20, 3), Vector3i(1, 34, 3), SHIRT)
    _box(cells, Vector3i(-3, 31, 3), Vector3i(2, 34, 3), SHIRT)
    _box(cells, Vector3i(-5, 31, 4), Vector3i(-4, 34, 4), JACKET_DARK)
    _box(cells, Vector3i(3, 31, 4), Vector3i(4, 34, 4), JACKET_DARK)
    for x: int in [-7, 4]:
        _box(cells, Vector3i(x, 25, 4), Vector3i(x + 2, 28, 4), JACKET_DARK)
        _box(cells, Vector3i(x, 28, 4), Vector3i(x + 2, 29, 4), JACKET_LIGHT)
        cells[Vector3i(x + 1, 28, 4)] = BRASS
    for y: int in [21, 24, 27, 30]:
        cells[Vector3i(2, y, 4)] = BRASS
    _box(cells, Vector3i(-7, 32, -4), Vector3i(6, 32, -4), JACKET_LIGHT)
    _box(cells, Vector3i(-1, 23, -4), Vector3i(-1, 31, -4), JACKET_DARK)
    return cells

func _arm(side: int) -> Dictionary[Vector3i, Color]:
    var cells: Dictionary[Vector3i, Color] = {}
    var inner := 9 if side > 0 else -14
    var outer := inner + 4 if side > 0 else inner
    _box(cells, Vector3i(inner, 24, -3), Vector3i(inner + 4, 32, 2), JACKET)
    _box(cells, Vector3i(inner + 1, 32, -2), Vector3i(inner + 3, 33, 2), JACKET_LIGHT)
    _box(cells, Vector3i(inner, 23, -3), Vector3i(inner + 4, 24, 2), JACKET_DARK)
    _box(cells, Vector3i(inner + 1, 19, -2), Vector3i(inner + 3, 22, 1), SKIN)
    _box(cells, Vector3i(inner + 1, 20, 2), Vector3i(inner + 3, 21, 2), SKIN_LIGHT)
    _box(cells, Vector3i(outer, 27, 0), Vector3i(outer, 30, 2), JACKET_LIGHT)
    return cells

func _leg(side: int) -> Dictionary[Vector3i, Color]:
    var cells: Dictionary[Vector3i, Color] = {}
    var x := 1 if side > 0 else -7
    var seam := x + 5 if side > 0 else x
    _box(cells, Vector3i(x, 4, -3), Vector3i(x + 5, 19, 3), PANTS)
    _box(cells, Vector3i(seam, 5, 3), Vector3i(seam, 16, 3), PANTS_DARK)
    _box(cells, Vector3i(x + 1, 11, 3), Vector3i(x + 4, 11, 3), PANTS_LIGHT)
    _box(cells, Vector3i(x + 1, 16, 3), Vector3i(x + 3, 17, 3), PANTS_LIGHT)
    _box(cells, Vector3i(x, 0, -4), Vector3i(x + 5, 1, 5), SOLE)
    _box(cells, Vector3i(x, 2, -3), Vector3i(x + 5, 4, 4), BOOT)
    _box(cells, Vector3i(x + 1, 2, 5), Vector3i(x + 4, 3, 5), BOOT)
    _box(cells, Vector3i(x + 1, 4, 4), Vector3i(x + 4, 4, 4), BRASS)
    return cells

func _box(cells: Dictionary[Vector3i, Color], low: Vector3i, high: Vector3i, color: Color) -> void:
    for x in range(low.x, high.x + 1):
        for y in range(low.y, high.y + 1):
            for z in range(low.z, high.z + 1):
                cells[Vector3i(x, y, z)] = color

func _add_part(part_name: String, cells: Dictionary[Vector3i, Color], pivot: Vector3i) -> MeshInstance3D:
    voxel_count += cells.size()
    var part := MeshInstance3D.new()
    part.name = part_name
    part.position = Vector3(pivot) * CELL_SIZE
    part.mesh = _bake_mesh(cells, pivot)
    part.material_override = material
    add_child(part)
    return part

func _bake_mesh(cells: Dictionary[Vector3i, Color], pivot: Vector3i) -> ArrayMesh:
    var surface := SurfaceTool.new()
    surface.begin(Mesh.PRIMITIVE_TRIANGLES)
    var index := 0
    for normal: Vector3i in FACE_NORMALS:
        var tangent := Vector3i.UP if normal.x != 0 else Vector3i.RIGHT
        var bitangent := Vector3i(Vector3(tangent).cross(Vector3(normal)))
        var exposed: Dictionary[Vector3i, Color] = {}
        for cell: Vector3i in cells:
            if not cells.has(cell + normal):
                exposed[cell] = cells[cell]
        # Grow each exposed face into a same-color rectangle on its plane.
        for cell: Vector3i in exposed.keys():
            if not exposed.has(cell):
                continue
            var color := exposed[cell]
            var width := 1
            while exposed.get(cell + tangent * width, Color.TRANSPARENT) == color:
                width += 1
            var height := 1
            while _matches_row(exposed, cell + bitangent * height, tangent, width, color):
                height += 1
            for y in range(height):
                for x in range(width):
                    exposed.erase(cell + tangent * x + bitangent * y)
            var corner := Vector3(cell - pivot) + Vector3.ONE * 0.5
            corner += Vector3(normal - tangent - bitangent) * 0.5
            var u := Vector3(tangent * width)
            var v := Vector3(bitangent * height)
            for point: Vector3 in [corner, corner + u, corner + u + v, corner + v]:
                surface.set_normal(Vector3(normal))
                surface.set_color(color)
                surface.add_vertex(point * CELL_SIZE)
            for offset: int in [0, 1, 2, 0, 2, 3]:
                surface.add_index(index + offset)
            index += 4
    return surface.commit()

func _matches_row(faces: Dictionary[Vector3i, Color], start: Vector3i, step: Vector3i, width: int, color: Color) -> bool:
    for x in range(width):
        if faces.get(start + step * x, Color.TRANSPARENT) != color:
            return false
    return true
