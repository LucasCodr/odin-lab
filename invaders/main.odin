package invaders

import "core:math/rand"
import rl "vendor:raylib"

Assets :: struct {
	ship:   rl.Texture2D,
	enemy:  rl.Texture2D,
	bullet: rl.Texture2D,
	shoot:  rl.Sound,
	music:  rl.Music,
}

GameState :: struct {
	player:      Player,
	enemies:     [dynamic]Enemy,
	bullets:     [dynamic]Bullet,
	spawn_timer: f32,
	game_over:   bool,
	assets:      Assets,
}

main :: proc() {
	rl.InitWindow(1280, 720, "Invaders")
	rl.InitAudioDevice()
	defer rl.CloseWindow()
	defer rl.CloseAudioDevice()

	state := GameState {
		player = {500, 0},
		spawn_timer = 0.5,
		game_over = false,
		assets = {
			enemy = rl.LoadTexture("./assets/enemies.png"),
			bullet = rl.LoadTexture("./assets/bullet.png"),
			ship = rl.LoadTexture("./assets/ship.png"),
			shoot = rl.LoadSound("./assets/laser.wav"),
			music = rl.LoadMusicStream("./assets/background_music.mp3"),
		},
	}

	rl.PlayMusicStream(state.assets.music)

	defer rl.UnloadTexture(state.assets.ship)
	defer rl.UnloadTexture(state.assets.enemy)
	defer rl.UnloadTexture(state.assets.bullet)
	defer rl.UnloadSound(state.assets.shoot)
	defer rl.UnloadMusicStream(state.assets.music)

	game_loop: for !rl.WindowShouldClose() {
		rl.UpdateMusicStream(state.assets.music)
		update(&state)
		collisions(&state)
		rl.BeginDrawing()
		rl.ClearBackground(rl.BLACK)
		draw(state)
		rl.EndDrawing()
	}
}

update :: proc(state: ^GameState) {
	action := update_player(&state.player, state.assets); switch action {
	case .Shoot:
		append(
			&state.bullets,
			Bullet {
				pos = state.player.pos +
				{
						f32(state.assets.ship.width) * PLAYER_SCALE / 2 -
						f32(state.assets.bullet.width) / 2,
						-f32(state.assets.bullet.height),
					},
				vel = {0, -400},
			},
		)
		rl.PlaySound(state.assets.shoot)
	case .None:
	}

	if !state.game_over {
		state.spawn_timer -= rl.GetFrameTime()

		if state.spawn_timer <= 0 {
			x := rand.float32_range(0, f32(rl.GetScreenWidth()))
			append(
				&state.enemies,
				Enemy{pos = {x, -50}, vel = {0, 400}, texture_index = rand.int_range(0, 3)},
			)
			state.spawn_timer = 0.5
		}
	}

	for &enemy in state.enemies {
		update_enemy(&enemy)
	}

	for &bullet in state.bullets {
		update_bullet(&bullet)
	}

	remove_offscreen_obj(&state.enemies, true)
	remove_offscreen_obj(&state.bullets, false)
}

// Remove offscreen bullets and leave capacity available for reuse
remove_offscreen_obj :: proc(arr: ^$D/[dynamic]$T, isBottom: bool) {
	for i := len(arr) - 1; i >= 0; i -= 1 {
		if isBottom {
			if arr[i].pos.y > f32(rl.GetScreenHeight()) {
				unordered_remove(arr, i)
			}
		} else {
			if arr[i].pos.y < -20 {
				unordered_remove(arr, i)
			}
		}
	}
}

collisions :: proc(state: ^GameState) {
	for i := len(state.enemies) - 1; i >= 0; i -= 1 {
		enemy := state.enemies[i]
		if check_enemy_player_collision(enemy, state.player, state.assets) {
			state.game_over = true
			unordered_remove(&state.enemies, i)
			continue
		}

		for j := len(state.bullets) - 1; j >= 0; j -= 1 {
			if check_bullet_enemy_collision(enemy, state.bullets[j], state.assets) {
				unordered_remove(&state.enemies, i)
				unordered_remove(&state.bullets, j)
				break
			}
		}
	}
}

draw :: proc(state: GameState) {
	draw_player(state.player, state.assets)

	for enemy in state.enemies {
		draw_enemy(enemy, state.assets)
	}

	for bullet in state.bullets {
		draw_bullet(bullet, state.assets)
	}

	if state.game_over {
		text := rl.TextFormat("Game over. Reopen to play again :)")
		text_width := rl.MeasureText(text, 50)

		rl.DrawText(
			text,
			rl.GetScreenWidth() / 2 - text_width / 2,
			rl.GetScreenHeight() / 2,
			50,
			rl.WHITE,
		)
	}
}
