package main

import "core:fmt"

Vector :: struct {
	data: []f64,
}

vector_new :: proc(size: int) -> Vector {
	return Vector{make([]f64, size)}
}

vector_at :: proc(vector: Vector, i: int) -> f64 {
	return vector.data[i]
}

vector_set :: proc(vector: Vector, i: int, value: f64) {
	vector.data[i] = value
}

vector_len :: proc(vector: Vector) -> int {
	return len(vector.data)
}

vector_add :: proc(vector1, vector2: Vector) -> Vector {
	assert(vector_len(vector1) == vector_len(vector2), "mismatched lengths")

	result := vector_new(vector_len(vector1))

	for i in 0 ..< vector_len(vector1) {
		vector_set(result, i, vector_at(vector1, i) + vector_at(vector2, i))
	}

	return result
}


main :: proc() {
	vector1 := vector_new(2)
	vector2 := vector_new(2)

	vector_set(vector1, 0, 2)
	vector_set(vector2, 0, 2)

	fmt.println(vector1)
	fmt.println(vector2)
	fmt.println(vector_add(vector1, vector2))
}
