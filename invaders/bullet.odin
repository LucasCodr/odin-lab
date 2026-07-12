package invaders

import rl "vendor:raylib"

BULLET_RADIUS :: 5

Bullet :: struct {
	pos: rl.Vector2,
	vel: rl.Vector2,
}

update_bullet :: proc(bullet: ^Bullet) {
	bullet.pos += bullet.vel * rl.GetFrameTime()
}

draw_bullet :: proc(bullet: Bullet, assets: Assets) {
	rl.DrawTextureV(assets.bullet, bullet.pos, rl.WHITE)
}
