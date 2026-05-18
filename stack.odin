package main

import "core:fmt"
import "core:slice"

Sample :: struct {
	ts:        f64,
	functions: []string,
}

Event :: struct {
	kind: string,
	ts:   f64,
	name: string,
}

diff_calls :: proc(prev, current: Sample) -> ([dynamic]string, [dynamic]string) {
	enter := [dynamic]string{}
	exit := [dynamic]string{}

	for current_fn in current.functions {
		if !slice.contains(prev.functions, current_fn) {
			append(&enter, current_fn)
		}
	}

	for prev_fn in prev.functions {
		if !slice.contains(current.functions, prev_fn) {
			append(&exit, prev_fn)
		}
	}

	slice.reverse(exit[:])

	return enter, exit
}

convertToTrace :: proc(samples: []Sample) -> [dynamic]Event {
	stack := make([dynamic]Event, 0, 0)

	for sample, i in samples {
		if (i == 0) {
			for call in sample.functions {
				append(&stack, Event{"start", sample.ts, call})
			}
		} else {
			enters, exits := diff_calls(samples[i - 1], sample)

			for start_call in enters {
				append(&stack, Event{"start", sample.ts, start_call})
			}

			for end_call in exits {
				append(&stack, Event{"end", sample.ts, end_call})
			}

			fmt.println("Enters", enters[:])
			fmt.println("Exits", exits[:])

			delete(enters)
			delete(exits)
		}
	}

	return stack
}

main :: proc() {
	s1 := Sample{1, {"main", "factorial", "factorial"}}
	s2 := Sample{2, {"main", "factorial", "factorial", "factorial"}}
	s3 := Sample{20, {}}

	samples := []Sample{s1, s2, s3}

	events := convertToTrace(samples)

	for event in events {
		fmt.println(event.kind, event.ts, event.name)
	}

	delete(events)
}
