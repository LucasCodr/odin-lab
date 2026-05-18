package main

import "core:fmt"

palindrome :: proc(word: string) -> bool {
	if len(word) <= 1 {
		return true
	}

	if word[0] != word[len(word) - 1] {
		return false
	}

	return palindrome(word[1:len(word) - 1])
}

main :: proc() {
	fmt.println(palindrome("macaco"))
	fmt.println(palindrome("racecar"))
	fmt.println(palindrome("a"))
}
