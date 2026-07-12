package invaders

import rl "vendor:raylib"

check_enemy_player_collision :: proc(enemy: Enemy, player: Player, assets: Assets) -> bool {
	player_rect := rl.Rectangle {
		x      = player.pos.x,
		y      = player.pos.y,
		width  = f32(assets.ship.width) * PLAYER_SCALE,
		height = f32(assets.ship.height) * PLAYER_SCALE,
	}


	enemy_rect := rl.Rectangle {
		x      = enemy.pos.x,
		y      = enemy.pos.y,
		width  = f32(assets.enemy.width) / 3,
		height = f32(assets.enemy.height),
	}

	return rl.CheckCollisionRecs(enemy_rect, player_rect)
}

check_bullet_enemy_collision :: proc(enemy: Enemy, bullet: Bullet, assets: Assets) -> bool {
	enemy_rect := rl.Rectangle {
		x      = enemy.pos.x,
		y      = enemy.pos.y,
		width  = f32(assets.enemy.width) / 3,
		height = f32(assets.enemy.height),
	}

	return rl.CheckCollisionCircleRec(bullet.pos, BULLET_RADIUS, enemy_rect)
}
