/*
	Odin implementation inspired by a recreational programming session with mr zozin
	Credits: https://www.youtube.com/watch?v=n-S9DBwPGTo
*/

package main

import "core:log"
import "core:os"
import "core:sort"
import "core:strings"
import "core:time"

SLOTS_SIZE :: 1000

FreqKV :: struct {
	key:   string,
	value: uint,
}

find_key :: proc(haystack: []FreqKV, needle: string) -> Maybe(^FreqKV) {
	for i in 0 ..< len(haystack) {
		if strings.equal_fold(haystack[i].key, needle) {
			return &haystack[i]
		}
	}

	return nil
}

compare :: proc(a, b: FreqKV) -> int {
	return cast(int)a.value - cast(int)b.value
}

tokenize :: proc(words: []string) -> [dynamic]FreqKV {
	kvs := [dynamic]FreqKV{}

	for word in words[0:100] {
		if kv, ok := find_key(kvs[:], word).?; ok {
			kv.value += 1
		} else {
			new_kv := FreqKV {
				key   = word,
				value = 1,
			}

			append(&kvs, new_kv)
		}
	}

	return kvs
}

naive_analysis :: proc(words: []string) {
	kvs := [dynamic]FreqKV{}
	defer delete(kvs)

	start := time.now()
	kvs = tokenize(words)
	elapsed := time.since(start)

	log.info("took", elapsed)
}

hash :: proc(word: string) -> uint {
	result: uint = 5381
	bytes := transmute([]u8)word

	for byte in bytes {
		result += uint(byte)
	}

	return result % SLOTS_SIZE
}

main :: proc() {
	context.logger = log.create_console_logger()

	file, err := os.read_entire_file("t8.shakespeare.txt", context.allocator)
	if err != nil {log.error(err)}
	defer delete(file)

	words := strings.fields(cast(string)file, context.allocator)
	defer delete(words)

	// naive_analysis(words)

	slots := make([]FreqKV, SLOTS_SIZE)

	for word in words[0:1000] {
		h := hash(word)

		if slots[h].key == "" {
			slots[h] = FreqKV {
				key   = word,
				value = 1,
			}
		} else {
			slots[h].value += 1
		}
	}

	sort.quick_sort_proc(slots, compare)
	log.info("slots", slots)
}
