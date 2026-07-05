package pong

import "core:fmt"
import "core:math/rand"
import rl "vendor:raylib"

Physics :: struct {
	vel:      rl.Vector2,
	position: rl.Vector2,
}

GameState :: struct {
	ball:    Ball,
	paddles: [2]Paddle,
}

check_score :: proc(ball: ^Ball) -> (scored: bool, side: PaddleSide) {
	if ball.physics.position.x < -BALL_RADIUS {
		return true, .RIGHT
	}

	if ball.physics.position.x > f32(rl.GetScreenWidth()) + BALL_RADIUS {
		return true, .LEFT
	}

	return false, {}
}

main :: proc() {
	rl.InitWindow(1280, 720, "Pong")
	defer rl.CloseWindow()

	state := GameState {
		ball = {physics = {position = screen_center(), vel = {400, 0}}},
		paddles = {
			{
				side = .LEFT,
				keys = {.W, .S},
				physics = {position = {0, centered_rect_pos(PADDLE_SIZE).y}},
			},
			{
				side = .RIGHT,
				keys = {.UP, .DOWN},
				physics = {
					position = {
						f32(rl.GetScreenWidth()) - PADDLE_SIZE.x,
						centered_rect_pos(PADDLE_SIZE).y,
					},
				},
			},
		},
	}

	game_loop: for !rl.WindowShouldClose() {
		for &paddle in state.paddles {
			update_paddle(&paddle)
		}

		update_ball(&state.ball)

		// collisions
		for paddle in state.paddles {
			resolve_ball_paddle_collision(&state.ball, paddle)
		}

		// draw
		rl.BeginDrawing()
		{
			rl.ClearBackground(rl.BLACK)
			if scored, scorer := check_score(&state.ball); scored {
				state.ball.physics.vel = {0, 0}

				winner_text := rl.TextFormat(
					"Winner: %s :D",
					"RIGHT" if scorer == .RIGHT else "LEFT",
				)

				reset_text := rl.TextFormat("Press 'R' to play again.")

				winner_text_width := rl.MeasureText(winner_text, 100)
				reset_text_width := rl.MeasureText(reset_text, 50)

				rl.DrawText(
					winner_text,
					rl.GetScreenWidth() / 2 - winner_text_width / 2,
					rl.GetScreenHeight() / 2 - 100,
					100,
					rl.WHITE,
				)

				rl.DrawText(
					reset_text,
					rl.GetScreenWidth() / 2 - reset_text_width / 2,
					rl.GetScreenHeight() / 2 + 50,
					50,
					rl.WHITE,
				)

				if rl.IsKeyPressed(.R) {
					state.ball.physics.position = screen_center()
					velocities := []f32{-400, 400}

					state.ball.physics.vel = {rand.choice(velocities[:]), 0}
				}
			}
			for paddle in state.paddles {
				draw_paddle(paddle)
			}
			draw_ball(state.ball)
		}
		rl.EndDrawing()
	}

	fmt.println("Pong")
}
