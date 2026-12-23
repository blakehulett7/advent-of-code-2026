package main

import "./metrics"
import "core:fmt"
import "core:os"
import "core:slice"

Error :: union {
	os.Error,
	int,
}

Id_Count :: struct {
	ID:    int,
	Count: int,
}

Input_Text :: #load("input.txt")
Input_Int :: #load("input.int")

main :: proc() {
	fmt.println("Jesus is Lord")

	res: int

	err := find_highest_no_parse_v2(&res)
	if err != nil && err != 0 {
		os.exit(1)
	}
	fmt.println(res)

	err = find_highest_no_map_v3(&res)
	if err != nil && err != 0 {
		os.exit(1)
	}
	fmt.println(res)

	err = find_lowest_no_parse_v2(&res)
	if err != nil && err != 0 {
		os.exit(1)
	}
	fmt.println(res)

	err = find_lowest_no_map_v3(&res)
	if err != nil && err != 0 {
		os.exit(1)
	}
	fmt.println(res)
}

find_highest_no_map_v3 :: proc(res: ^int) -> Error {
	metrics.begin_profiler()
	ids := slice.reinterpret([]int, Input_Int)

	highest: Id_Count
	higher: Id_Count
	high: Id_Count

	id_counts: [1000]int
	{
		metrics.profile("aggegrate counts")
		for id in ids {
			id_counts[id] += 1
			update_mode(&highest, &higher, &high, Id_Count{ID = id, Count = id_counts[id]})
		}
	}

	res^ = highest.ID * higher.ID * high.ID
	return 0
}

find_highest_no_parse_v2 :: proc(res: ^int) -> Error {
	metrics.begin_profiler()
	ids := slice.reinterpret([]int, Input_Int)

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

update_mode :: proc(highest, higher, high: ^Id_Count, incoming: Id_Count) {
	if incoming.Count < high.Count {
		return
	}

	if incoming.Count < higher.Count {
		high^ = incoming
		return
	}

	high^ = higher^

	if incoming.Count < highest.Count {
		higher^ = incoming
		return
	}

	higher^ = highest^
	highest^ = incoming
}

find_lowest_no_map_v3 :: proc(res: ^int) -> Error {
	metrics.begin_profiler()
	ids := slice.reinterpret([]int, Input_Int)

	lowest: Id_Count
	lowest.Count = 0xffffffff
	lower: Id_Count
	lower.Count = 0xffffffff
	low: Id_Count
	low.Count = 0xffffffff

	id_counts: [1000]int
	{
		metrics.profile("aggegrate counts")
		for id in ids {
			id_counts[id] += 1
		}
	}

	{
		metrics.profile("find lowest")
		for count, id in id_counts {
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

update_mode_lowest :: proc(lowest, lower, low: ^Id_Count, incoming: Id_Count) {
	if incoming.Count == 0 {
		return
	}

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
