package invaders

import rl "vendor:raylib"

Enemy :: struct {
	pos:           rl.Vector2,
	vel:           rl.Vector2,
	texture_index: int,
}

update_enemy :: proc(enemy: ^Enemy) {
	enemy.pos += enemy.vel * rl.GetFrameTime()
}

draw_enemy :: proc(enemy: Enemy, assets: Assets) {
	enemy_width := f32(assets.enemy.width) / 3

	source := rl.Rectangle {
		x      = f32(enemy.texture_index) * enemy_width,
		y      = 0,
		width  = enemy_width,
		height = f32(assets.enemy.height),
	}

	rl.DrawTextureRec(assets.enemy, source, enemy.pos, rl.WHITE)
}
