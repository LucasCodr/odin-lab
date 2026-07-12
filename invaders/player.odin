package invaders

import rl "vendor:raylib"

Player :: struct {
	pos: rl.Vector2,
	vel: rl.Vector2,
}

PlayerActions :: enum {
	None,
	Shoot,
}

PLAYER_VELOCITY :: 600
PLAYER_SCALE :: 0.25

update_player :: proc(player: ^Player, assets: Assets) -> PlayerActions {
	player.vel = {0, 0}

	if rl.IsKeyDown(.RIGHT) {
		player.vel.x += PLAYER_VELOCITY
	}
	if rl.IsKeyDown(.LEFT) {
		player.vel.x -= PLAYER_VELOCITY
	}
	if rl.IsKeyDown(.UP) {
		player.vel.y -= PLAYER_VELOCITY
	}
	if rl.IsKeyDown(.DOWN) {
		player.vel.y += PLAYER_VELOCITY
	}

	player.pos += player.vel * rl.GetFrameTime()

	player.pos.x = clamp(
		player.pos.x,
		0,
		f32(rl.GetScreenWidth()) - f32(assets.ship.width) * PLAYER_SCALE,
	)

	player.pos.y = clamp(
		player.pos.y,
		0,
		f32(rl.GetScreenHeight()) - f32(assets.ship.height) * PLAYER_SCALE,
	)

	if rl.IsKeyPressed(.SPACE) {
		return .Shoot
	}

	return .None
}

draw_player :: proc(player: Player, assets: Assets) {
	rl.DrawTextureEx(assets.ship, player.pos, 0, PLAYER_SCALE, rl.WHITE)
}
