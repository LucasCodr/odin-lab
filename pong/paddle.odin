package pong

import rl "vendor:raylib"

PADDLE_SIZE :: rl.Vector2{20, 100}

PaddleSide :: enum {
	LEFT,
	RIGHT,
}

PaddleKeys :: struct {
	up:   rl.KeyboardKey,
	down: rl.KeyboardKey,
}

Paddle :: struct {
	physics: Physics,
	side:    PaddleSide,
	keys:    PaddleKeys,
}

update_paddle :: proc(paddle: ^Paddle) {
	paddle.physics.vel = {0, 0}

	if rl.IsKeyDown(paddle.keys.up) {
		paddle.physics.vel.y -= 400
	}

	if rl.IsKeyDown(paddle.keys.down) {
		paddle.physics.vel.y += 400
	}

	paddle.physics.position.y += paddle.physics.vel.y * rl.GetFrameTime()

	paddle.physics.position.y = clamp(
		paddle.physics.position.y,
		0,
		f32(rl.GetScreenHeight()) - PADDLE_SIZE.y,
	)
}

draw_paddle :: proc(paddle: Paddle) {
	rl.DrawRectangleV(paddle.physics.position, PADDLE_SIZE, rl.WHITE)
}
