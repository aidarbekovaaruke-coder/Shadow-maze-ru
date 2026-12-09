extends ColorRect
class_name MenuBackdrop

## Vibrant spring forest green background (#2E5A27 to #4B8B3B) with sunlit canopy glow,
## blocky mossy stone labyrinth silhouettes, and spring vines with white flowers.

func _ready() -> void:
	queue_redraw()

func _notification(what: int) -> void:
	if what == NOTIFICATION_RESIZED:
		queue_redraw()

func _draw() -> void:
	var w: float = size.x
	var h: float = size.y
	if w <= 0.0 or h <= 0.0:
		return

	# 1. Base Gradient: Deep Forest Canopy (#2E5A27) -> Vibrant Meadow Green (#4B8B3B) -> Rich Moss (#2E5A27)
	var deep_forest: Color = Color(0.180, 0.353, 0.153, 1.0)   # #2E5A27
	var bright_spring: Color = Color(0.294, 0.545, 0.231, 1.0) # #4B8B3B
	var sun_meadow: Color = Color(0.353, 0.620, 0.275, 1.0)    # #5A9E46

	var top_pts := PackedVector2Array([Vector2(0, 0), Vector2(w, 0), Vector2(w, h * 0.48), Vector2(0, h * 0.48)])
	var top_cols := PackedColorArray([deep_forest, deep_forest, bright_spring, bright_spring])
	draw_polygon(top_pts, top_cols)

	var btm_pts := PackedVector2Array([Vector2(0, h * 0.48), Vector2(w, h * 0.48), Vector2(w, h), Vector2(0, h)])
	var btm_cols := PackedColorArray([bright_spring, bright_spring, deep_forest, deep_forest])
	draw_polygon(btm_pts, btm_cols)

	# 2. Sunlit Radial Canopy Highlight in the Center (matching logo's bright center)
	var glow_center := Vector2(w * 0.5, h * 0.42)
	var glow_radii: Array[float] = [w * 0.46, w * 0.32, w * 0.19]
	var glow_colors: Array[Color] = [
		Color(sun_meadow.r, sun_meadow.g, sun_meadow.b, 0.28),
		Color(0.459, 0.725, 0.345, 0.22),
		Color(0.961, 0.855, 0.431, 0.12)
	]
	for i in range(glow_radii.size()):
		draw_circle(glow_center, glow_radii[i], glow_colors[i], true, -1.0, true)

	# 3. Distant Blocky Pixel-Art Mossy Stone Labyrinth Silhouettes
	var stone_sil := Color(0.145, 0.286, 0.129, 0.38)
	var moss_cap := Color(0.416, 0.690, 0.298, 0.26)
	var arch_xs: Array[float] = [w * 0.15, w * 0.5, w * 0.85]
	var arch_ws: Array[float] = [w * 0.20, w * 0.30, w * 0.20]
	var arch_hs: Array[float] = [h * 0.62, h * 0.72, h * 0.62]

	for i in range(arch_xs.size()):
		var cx: float = arch_xs[i]
		var half_w: float = arch_ws[i] * 0.5
		var ah: float = arch_hs[i]
		var pillar_w: float = maxf(24.0, half_w * 0.26)
		var top_y: float = h - ah

		# Left and right stepped stone pillars
		draw_rect(Rect2(cx - half_w, top_y + 24.0, pillar_w, ah - 24.0), stone_sil)
		draw_rect(Rect2(cx + half_w - pillar_w, top_y + 24.0, pillar_w, ah - 24.0), stone_sil)
		# Stepped pixel lintel across the top
		draw_rect(Rect2(cx - half_w + 12.0, top_y + 12.0, half_w * 2.0 - 24.0, 24.0), stone_sil)
		draw_rect(Rect2(cx - half_w + 28.0, top_y, half_w * 2.0 - 56.0, 14.0), stone_sil)
		# Leaf-green moss trim along top of stone blocks
		draw_rect(Rect2(cx - half_w + 28.0, top_y, half_w * 2.0 - 56.0, 6.0), moss_cap)

	# 4. Crisp Pixel-Art Vine Blocks & White Spring Flowers in Upper Corners
	var vine_dark := Color(0.169, 0.282, 0.141, 0.65)
	var leaf_mid := Color(0.294, 0.545, 0.231, 0.75)
	var leaf_hi := Color(0.416, 0.690, 0.298, 0.82)
	var px: float = 8.0

	var leaf_blocks: Array[Vector2] = [
		Vector2(0, 0), Vector2(1, 0), Vector2(2, 0), Vector2(3, 0), Vector2(0, 1), Vector2(1, 1), Vector2(0, 2),
		Vector2(2, 1), Vector2(4, 0), Vector2(1, 2)
	]
	for cell in leaf_blocks:
		var lx: float = cell.x * px * 2.0
		var ly: float = cell.y * px * 2.0
		var col: Color = leaf_hi if int(cell.x + cell.y) % 2 == 0 else leaf_mid
		draw_rect(Rect2(lx, ly, px * 2.0, px * 2.0), col)
		draw_rect(Rect2(w - lx - px * 2.0, ly, px * 2.0, px * 2.0), col)

	# Hanging pixel vines
	var vine_cols: Array[float] = [px * 2.0, px * 6.0, w - px * 3.0, w - px * 7.0]
	var vine_lens: Array[int] = [5, 3, 4, 6]
	for vi in range(vine_cols.size()):
		for seg in range(vine_lens[vi]):
			var vy: float = px * 4.0 + float(seg) * px * 2.0
			draw_rect(Rect2(vine_cols[vi], vy, px, px * 1.5), vine_dark if seg % 2 == 0 else leaf_hi)

	# Pixel White Spring Blossoms with Golden Centers (matching shield logo)
	var flower_centers: Array[Vector2] = [
		Vector2(px * 4.5, px * 3.0),
		Vector2(px * 1.5, px * 7.5),
		Vector2(w - px * 4.5, px * 3.0),
		Vector2(w - px * 1.5, px * 8.5),
		Vector2(w * 0.14, h * 0.86),
		Vector2(w * 0.86, h * 0.84)
	]
	var petal_col := Color(0.97, 0.98, 0.92, 0.92)
	var center_col := Color(0.961, 0.690, 0.255, 0.98) # #F5B041
	var f_px: float = 5.0
	for fc in flower_centers:
		draw_rect(Rect2(fc.x - f_px, fc.y - f_px * 2.0, f_px * 2.0, f_px), petal_col)
		draw_rect(Rect2(fc.x - f_px, fc.y + f_px, f_px * 2.0, f_px), petal_col)
		draw_rect(Rect2(fc.x - f_px * 2.0, fc.y - f_px, f_px, f_px * 2.0), petal_col)
		draw_rect(Rect2(fc.x + f_px, fc.y - f_px, f_px, f_px * 2.0), petal_col)
		draw_rect(Rect2(fc.x - f_px * 0.5, fc.y - f_px * 0.5, f_px, f_px), center_col)

