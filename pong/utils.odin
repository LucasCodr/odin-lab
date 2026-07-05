package pong

import rl "vendor:raylib"

// Calculates the center position of a vector in the screen
centered_rect_pos :: proc(size: rl.Vector2) -> rl.Vector2 {
	return {f32(rl.GetScreenWidth()) / 2 - size.x / 2, f32(rl.GetScreenHeight()) / 2 - size.y / 2}
}

screen_center :: proc() -> rl.Vector2 {
	return {f32(rl.GetScreenWidth()) / 2, f32(rl.GetScreenHeight()) / 2}
}
