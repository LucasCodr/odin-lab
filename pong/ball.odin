package pong

import "core:fmt"
import rl "vendor:raylib"

BALL_RADIUS :: 20

Ball :: struct {
	physics: Physics,
}

update_ball :: proc(ball: ^Ball) {
	ball.physics.position += ball.physics.vel * rl.GetFrameTime()

	if ball.physics.position.y < BALL_RADIUS ||
	   ball.physics.position.y > f32(rl.GetScreenHeight()) - BALL_RADIUS {
		ball.physics.vel.y = -ball.physics.vel.y
	}
}

draw_ball :: proc(ball: Ball) {
	rl.DrawCircleV(ball.physics.position, BALL_RADIUS, rl.RED)
}
