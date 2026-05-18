package main

import rl "vendor:raylib"

BACKGROUND_COLOR :: rl.Color{18, 18, 18, 255}

WINDOW_FACTOR :: 80
WINDOW_WIDTH :: 16 * WINDOW_FACTOR
WINDOW_HEIGHT :: 9 * WINDOW_FACTOR

RADIUS :: 30
CIRCLE_WIDTH :: RADIUS * 2
FONT_SIZE :: 30

GAP :: 20

init_window :: proc() {
	rl.InitWindow(WINDOW_WIDTH, WINDOW_HEIGHT, "Binary Search")
	rl.SetTargetFPS(60)
	rl.SetConfigFlags({.VSYNC_HINT})
}

main :: proc() {
	arr := []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10}

	state := Search_State {
		low           = 0,
		high          = len(arr) - 1,
		current_index = -1,
		target        = 3,
		found_index   = -1,
		step_delay    = 2,
	}

	init_window()
	defer rl.CloseWindow()

	total_width := cast(f32)(CIRCLE_WIDTH * len(arr) + GAP * (len(arr) - 1))
	current_index := -1

	binary_search(arr, &state)

	main_loop: for !rl.WindowShouldClose() {
		rl.BeginDrawing()
		rl.ClearBackground(BACKGROUND_COLOR)
		dt := rl.GetFrameTime()
		state.elapsed += dt

		if !state.done && state.elapsed >= state.step_delay {
			state.elapsed = 0
			binary_search(arr, &state)
		}

		circle_position := rl.Vector2 {
			WINDOW_WIDTH * 0.5 - total_width * 0.5 + RADIUS,
			WINDOW_HEIGHT * 0.70,
		}

		rl.DrawText(rl.TextFormat("Low %i", state.low), WINDOW_WIDTH / 2, 100, 30, rl.WHITE)
		rl.DrawText(rl.TextFormat("High %i", state.high), WINDOW_WIDTH / 2, 150, 30, rl.WHITE)
		rl.DrawText(
			rl.TextFormat("Half %i", state.current_index),
			WINDOW_WIDTH / 2,
			200,
			30,
			rl.WHITE,
		)

		if state.found_index != -1 {
			rl.DrawText(
				rl.TextFormat("Found element at %i", state.current_index),
				WINDOW_WIDTH / 2,
				250,
				30,
				rl.WHITE,
			)
		}

		for i in 0 ..= len(arr) - 1 {
			label := rl.TextFormat("%d", arr[i])
			text_width := rl.MeasureText(label, FONT_SIZE)

			color := rl.BLUE
			if state.current_index == i {
				color = rl.RED
			} else if i < state.low || i > state.high {
				color = rl.Color{50, 50, 50, 255}
			}

			rl.DrawCircleV(
				circle_position,
				RADIUS,
				color,
			)

			rl.DrawText(
				label,
				cast(i32)(circle_position.x - cast(f32)text_width * 0.5),
				cast(i32)(circle_position.y - cast(f32)FONT_SIZE * 0.5),
				30,
				rl.WHITE,
			)
			circle_position.x += CIRCLE_WIDTH + GAP
		}


		rl.EndDrawing()
	}
}
