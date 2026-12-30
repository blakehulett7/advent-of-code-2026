package main

import "../metrics"
import "core:fmt"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"

find_highest_v0 :: proc(res: ^int) -> Error {
	metrics.begin_profiler()
	input: []byte
	{
		metrics.profile("read data")
		input = os.read_entire_file("input.txt", context.temp_allocator) or_return
	}
	s := string(input)

	ids := make([dynamic]int)

	{
		metrics.profile("parse data")
		for line in strings.split_lines_iterator(&s) {
			id, ok := strconv.parse_int(line)
			if !ok {
				fmt.printf("unexpected string: %s\n", line)
				return 1
			}
			append(&ids, id)
		}
	}

	highest: Id_Count
	higher: Id_Count
	high: Id_Count

	id_counts := make(map[int]int, len(ids))
	{
		metrics.profile("aggegrate counts")
		for id in ids {
			count, ok := id_counts[id]
			if !ok {
				id_counts[id] = 1
				update_mode(&highest, &higher, &high, Id_Count{ID = id, Count = count})
				continue
			}

			id_counts[id] += 1
			update_mode(&highest, &higher, &high, Id_Count{ID = id, Count = id_counts[id]})
		}
	}

	res^ = highest.ID * higher.ID * high.ID
	return 0
}

find_highest_no_read_v1 :: proc(res: ^int) -> Error {
	metrics.begin_profiler()
	s := string(Input_Text)

	ids := make([dynamic]int)

	{
		metrics.profile("parse data")
		for line in strings.split_lines_iterator(&s) {
			id, ok := strconv.parse_int(line)
			if !ok {
				fmt.printf("unexpected string: %s\n", line)
				return 1
			}
			append(&ids, id)
		}
	}

	highest: Id_Count
	higher: Id_Count
	high: Id_Count

	id_counts := make(map[int]int, len(ids))
	{
		metrics.profile("aggegrate counts")
		for id in ids {
			count, ok := id_counts[id]
			if !ok {
				id_counts[id] = 1
				update_mode(&highest, &higher, &high, Id_Count{ID = id, Count = count})
				continue
			}

			id_counts[id] += 1
			update_mode(&highest, &higher, &high, Id_Count{ID = id, Count = id_counts[id]})
		}
	}

	res^ = highest.ID * higher.ID * high.ID
	return 0
}

find_lowest_v0 :: proc(res: ^int) -> Error {
	metrics.begin_profiler()

	input: []byte
	{
		metrics.profile("read data")
		input = os.read_entire_file("input.txt", context.temp_allocator) or_return
	}
	s := string(input)

	ids := make([dynamic]int)

	{
		metrics.profile("parse data")
		for line in strings.split_lines_iterator(&s) {
			id, ok := strconv.parse_int(line)
			if !ok {
				fmt.printf("unexpected string: %s\n", line)
				return 1
			}
			append(&ids, id)
		}
	}

	lowest: Id_Count
	lowest.Count = 0xffffffff
	lower: Id_Count
	lower.Count = 0xffffffff
	low: Id_Count
	low.Count = 0xffffffff

	id_counts := make(map[int]int, len(ids))
	{
		metrics.profile("aggegrate counts")
		for id in ids {
			count, ok := id_counts[id]
			if !ok {
				id_counts[id] = 1
				continue
			}

			id_counts[id] += 1
		}
	}

	{
		metrics.profile("find lowest")
		for id, count in id_counts {
			update_mode_lowest(&lowest, &lower, &low, Id_Count{ID = id, Count = count})
		}
	}

	res^ = lowest.ID * lower.ID * low.ID
	return 0
}

find_lowest_no_read_v1 :: proc(res: ^int) -> Error {
	metrics.begin_profiler()
	s := string(Input_Text)

	ids := make([dynamic]int)

	{
		metrics.profile("parse data")
		for line in strings.split_lines_iterator(&s) {
			id, ok := strconv.parse_int(line)
			if !ok {
				fmt.printf("unexpected string: %s\n", line)
				return 1
			}
			append(&ids, id)
		}
	}

	lowest: Id_Count
	lowest.Count = 0xffffffff
	lower: Id_Count
	lower.Count = 0xffffffff
	low: Id_Count
	low.Count = 0xffffffff

	id_counts := make(map[int]int, len(ids))
	{
		metrics.profile("aggegrate counts")
		for id in ids {
			count, ok := id_counts[id]
			if !ok {
				id_counts[id] = 1
				continue
			}

			id_counts[id] += 1
		}
	}

	{
		metrics.profile("find lowest")
		for id, count in id_counts {
			update_mode_lowest(&lowest, &lower, &low, Id_Count{ID = id, Count = count})
		}
	}

	res^ = lowest.ID * lower.ID * low.ID
	return 0
}

find_lowest_no_parse_v2 :: proc(res: ^int) -> Error {
	metrics.begin_profiler()
	ids := slice.reinterpret([]int, Input_Int)

	lowest: Id_Count
	lowest.Count = 0xffffffff
	lower: Id_Count
	lower.Count = 0xffffffff
	low: Id_Count
	low.Count = 0xffffffff

	id_counts := make(map[int]int, len(ids))
	{
		metrics.profile("aggegrate counts")
		for id in ids {
			count, ok := id_counts[id]
			if !ok {
				id_counts[id] = 1
				continue
			}

			id_counts[id] += 1
		}
	}

	{
		metrics.profile("find lowest")
		for id, count in id_counts {
			update_mode_lowest(&lowest, &lower, &low, Id_Count{ID = id, Count = count})
		}
	}

	res^ = lowest.ID * lower.ID * low.ID
	return 0
}
