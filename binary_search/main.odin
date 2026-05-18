package main

Search_State :: struct {
	low, high:     int,
	current_index: int,
	target:        int,
	done:          bool,
	found_index:   int,
	elapsed:       f32,
	step_delay:    f32,
}

binary_search :: proc(arr: []int, state: ^Search_State) {
	if state.done {
		return
	}

	if state.low > state.high {
		state.done = true
		state.found_index = -1
		return
	}

	half := (state.low + state.high) / 2
	state.current_index = half

	if arr[half] == state.target {
		state.done = true
		state.found_index = half
		return
	}

	if arr[half] < state.target {
		state.low = half + 1
	} else {
		state.high = half - 1
	}
}
