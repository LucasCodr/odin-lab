package pong

import rl "vendor:raylib"

resolve_ball_paddle_collision :: proc(ball: ^Ball, paddle: Paddle) {
	rect := rl.Rectangle {
		x      = paddle.physics.position.x,
		y      = paddle.physics.position.y,
		width  = PADDLE_SIZE.x,
		height = PADDLE_SIZE.y,
	}

	if rl.CheckCollisionCircleRec(ball.physics.position, BALL_RADIUS, rect) {
		if ball.physics.vel.x > 0 {
			ball.physics.position.x = paddle.physics.position.x - BALL_RADIUS
		} else {
			ball.physics.position.x = paddle.physics.position.x + PADDLE_SIZE.x + BALL_RADIUS
		}

		ball.physics.vel.x = -ball.physics.vel.x

		// Hit offset, calculated by checking the distance of the ball from
		// the center of the paddle. Returns a value between -1 and 1.
		hit_offset :=
			(ball.physics.position.y - (paddle.physics.position.y + PADDLE_SIZE.y / 2)) /
			(PADDLE_SIZE.y / 2)

		ball.physics.vel.y = hit_offset * 400
	}
}
