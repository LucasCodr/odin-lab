package main

import "core:fmt"

find_smallest :: proc(arr: []int) -> int {
	smallest := arr[0]
	smallest_index := 0

	for i in 0 ..< len(arr) {
		if arr[i] < smallest {
			smallest = arr[i]
			smallest_index = i
		}
	}

	return smallest_index
}

selection_sort :: proc(arr: [dynamic]int) -> [dynamic]int {
	sorted_arr := make([dynamic]int, 0, len(arr))
	copied_arr := make([dynamic]int, len(arr))

	copy(copied_arr[:], arr[:])

	for i in 0 ..< len(arr) {
		smallest_index := find_smallest(copied_arr[:])
		append_elem(&sorted_arr, copied_arr[smallest_index])
		unordered_remove(&copied_arr, smallest_index)
	}

	delete(copied_arr)
	return sorted_arr
}

main :: proc() {
	list: [dynamic]int = {}

	for i in 0 ..< 10 {
		append(&list, 10 - i)
	}

	sorted := selection_sort(list)
	defer delete(sorted)

	fmt.printfln("Unsorted: %i", list)
	fmt.printfln("Sorted: %i", sorted)
}
