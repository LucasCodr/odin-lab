package main

import rl "vendor:raylib"

BOB_COLOR :: rl.RED
ROD_COLOR :: rl.WHITE
PIVOT_COLOR :: rl.BLUE
BACKGROUND_COLOR :: rl.Color{18, 18, 18, 255}

WINDOW_FACTOR :: 80
WINDOW_WIDTH :: 16 * WINDOW_FACTOR
WINDOW_HEIGHT :: 8 * WINDOW_FACTOR
BOB_RADIUS :: 50
PIVOT_RADIUS :: BOB_RADIUS * 0.25
ROD_THICKNESS :: 10
ROD_LENGTH :: 300

main :: proc() {
	defer rl.CloseWindow()

	rl.InitWindow(WINDOW_WIDTH, WINDOW_HEIGHT, "Pendulum")
	rl.SetTargetFPS(60)

	gravity := rl.Vector2{0, 250}

	pivot_position := rl.Vector2{WINDOW_WIDTH * 0.5, WINDOW_HEIGHT * 0.25}

	bob_position := pivot_position + {0, 1} * ROD_LENGTH
	bob_velocity := rl.Vector2{0, 0}
	bob_being_dragged := false

	for !rl.WindowShouldClose() {
		dt := rl.GetFrameTime()
		mouse := rl.GetMousePosition()

		rl.BeginDrawing()

		rl.ClearBackground(BACKGROUND_COLOR)
		rl.DrawLineEx(pivot_position, bob_position, ROD_THICKNESS, ROD_COLOR)

		bob_being_hovered := rl.CheckCollisionPointCircle(mouse, bob_position, BOB_RADIUS)

		if bob_being_dragged {
			bob_position = mouse
			direction := bob_position - pivot_position

			// if abs(rl.Vector2Length(direction) - ROD_LENGTH) > 1 {
			// 	bob_position = pivot_position + rl.Vector2Normalize(direction) * ROD_LENGTH
			// }

			if rl.IsMouseButtonReleased(rl.MouseButton.LEFT) {
				bob_being_dragged = false
			}
		} else {
			if bob_being_hovered {
				if rl.IsMouseButtonPressed(rl.MouseButton.LEFT) {
					bob_being_dragged = true
				}
			}
		}

		rl.DrawCircleV(bob_position, BOB_RADIUS, BOB_COLOR if bob_being_dragged else PIVOT_COLOR)
		rl.DrawCircleV(pivot_position, PIVOT_RADIUS, PIVOT_COLOR)
		rl.DrawText(rl.TextFormat("bob_velocity = %f", bob_velocity), 0, 0, 30, rl.WHITE)

		rl.DrawLineEx(bob_position, bob_position + gravity, ROD_THICKNESS, ROD_COLOR)

		rl.EndDrawing()
	}
}
