package main

import "core:fmt"

quicksort :: proc(list: []int) -> []int {
	if len(list) < 2 {
		return list
	}

	pivot := list[0]
	less := [dynamic]int{}
	greater := [dynamic]int{}
	defer delete(less)
	defer delete(greater)

	for n in list[1:] {
		if n <= pivot {
			append(&less, n)
		} else {
			append(&greater, n)
		}
	}

	result := [dynamic]int{}

	append(&result, ..quicksort(less[:]))
	append(&result, pivot)
	append(&result, ..quicksort(greater[:]))

	return result[:]
}

quicksorta :: proc(list: []int) {
	if len(list) < 2 {
		return
	}

	pivot := list[len(list) / 2]
	less, greater := 0, len(list) - 1
}

main :: proc() {
	list := []int{1, 3, 5, 9, 100, 2}
	fmt.println(quicksort(list))
}
