package main

import "base:builtin"
import "core:fmt"

countdown :: proc(from: int) {
	fmt.printf("%i,", from)

	if from == 0 {
		return
	}

	if from < 0 {
		countdown(from + 1)
	} else {
		countdown(from - 1)
	}
}

factorial :: proc(x: int) -> int {
	if x == 1 {
		return 1
	}

	return x * factorial(x - 1)
}

sum :: proc(list: []int) -> int {
	if len(list) == 0 {
		return 0
	}

	return list[0] + sum(list[1:])
}

count :: proc(list: []$T) -> int {
	if len(list) == 0 {
		return 0
	}

	return 1 + count(list[1:])
}

max :: proc(list: []int) -> int {
	if len(list) == 1 {
		return list[0]
	}

	return builtin.max(list[0], max(list[1:]))
}

binary_search :: proc(list: []int, item, low, high: int) -> int {
	if low > high {
		return -1
	}

	half := (low + high) / 2

	if list[half] == item {
		return half
	}

	if list[half] < item {
		return binary_search(list, item, half + 1, high)
	} else {
		return binary_search(list, item, low, half - 1)
	}
}

main :: proc() {
	list: []int = {1, 2, 3, 4, 5, 6}

	fmt.printfln("%i", sum(list))
	fmt.printfln("Count %i", count(list))
	fmt.printfln("Max %i", max(list))
	fmt.printfln("Search %i", binary_search(list, 3, 0, len(list) - 1))
	fmt.println(5 / 2)
}
