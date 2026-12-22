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

	lowest: Id_Count
	lowest.Count = 0xffffffff
	lower: Id_Count
	lower.Count = 0xffffffff
	low: Id_Count
	low.Count = 0xffffffff

	id_counts := make(map[int]int, len(ids))
	for id in ids {
		count, ok := id_counts[id]
		if !ok {
			id_counts[id] = 1
			continue
		}

		id_counts[id] += 1
	}

	for id, count in id_counts {
		update_mode_lowest(&lowest, &lower, &low, Id_Count{ID = id, Count = count})
	}

	res^ = lowest.ID * lower.ID * low.ID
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

update_mode_lowest :: proc(lowest, lower, low: ^Id_Count, incoming: Id_Count) {
	if incoming.Count > low.Count {
		return
	}

	if incoming.Count > lower.Count {
		low^ = incoming
		return
	}

	low^ = lower^

	if incoming.Count > lowest.Count {
		lower^ = incoming
		return
	}

	lower^ = lowest^
	lowest^ = incoming
}
