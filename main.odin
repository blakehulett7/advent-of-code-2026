package main

import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"

Error :: union {
	os.Error,
	int,
}

Id_Count :: struct {
	ID:    int,
	Count: int,
}

main :: proc() {
	fmt.println("Jesus is Lord")

	res: int

	err := run(&res)
	if err != nil && err != 0 {
		os.exit(1)
	}
	fmt.println(res)
}

run :: proc(res: ^int) -> Error {
	input := os.read_entire_file("input.txt", context.temp_allocator) or_return
	s := string(input)

	ids := make([dynamic]int)

	for line in strings.split_lines_iterator(&s) {
		id, ok := strconv.parse_int(line)
		if !ok {
			fmt.printf("unexpected string: %s\n", line)
			return 1
		}
		append(&ids, id)
	}

	highest: Id_Count
	higher: Id_Count
	high: Id_Count

	id_counts := make(map[int]int, len(ids))
	for id in ids {
		count, ok := id_counts[id]
		if !ok {
			id_counts[id] = 1
			update_mode(&highest, &higher, &high, Id_Count{ID = id, Count = 1})
			continue
		}

		id_counts[id] += 1
		update_mode(&highest, &higher, &high, Id_Count{ID = id, Count = id_counts[id]})
	}

	fmt.println(highest, higher, high)

	res^ = highest.ID * higher.ID * high.ID
	return 0
}

update_mode :: proc(highest, higher, high: ^Id_Count, incoming: Id_Count) {
	if highest.Count < incoming.Count {
		highest^ = incoming
		return
	}

	if higher.Count < incoming.Count {
		higher^ = incoming
		return
	}

	if high.Count < incoming.Count {
		high^ = incoming
	}
}
