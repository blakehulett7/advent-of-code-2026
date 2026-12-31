#+feature dynamic-literals
package main

import "../metrics"
import "core:fmt"
import "core:unicode/utf8"

input :: "brrgoooogrovgvrovoobovrrorogbbvbovrvvoobgvobrvorgbvorgbvooorrbbvbboorvrbrbbgoogorvogrgvvobvbovogvrogooobbgoggroorrobrvobvbborbboovobvgvgvobovrrovvgggrorobvrggorgoggrrovobgrborrorggrgvoborrbggvorgvgooobooogbrrgvvvgbovvbgrgobrvvogbrvvoggvgogbogbogvbrvorbvorvoobobvgobvgbvrgorbobrogggrgogovrobbrgrgrgogbgogvovbvboorgbvgbvvbogvrgggvorvoggvbrrrrgbvbgbboobborbovgogvoobgbgrborgooogvvrrbvovobbvgvgvbovovgbrvbggvrogrovvbgbvbgobobbrbrorrbobvbbgorogggoggggovrbbobvvrvvbbrogobgvrvrbrvgvvggoorrbbogbvrrrbbogrggoborgrobvoobbgvbgbgogvvbvbvbvrrvorbrbbbggvgbggggbvobobogrvvbrgrobvvgoggbbvrgbbrogrooobvoogoovbvovbvobovbgoobvogvovborvrvrorgooorbogggoooggogbrvvgovrbbvborovbbvrrbvvgoggrgvoggbrbobgoggorgbgvgggooovooroorobgooggbobogvoooggogorggorgovgovgoboooggbgoggbgogobrggrovgbrovrgvovvvorogoobgovbrvvogbvbrgborooogrbbovgrbborvorgvgbbooogrvgborvbgvvvrrboorggoggrorogbvroggobovvgbgvvbgrvrobovvrggbovvvrobboogovvgbgogvgbbgobbbbgbg"

main :: proc() {
	main_v1()
}

main_v1 :: proc() {
	metrics.begin_profiler()

	current_position: int
	distance_traveled: int

	{
		metrics.profile("calc loop")
		for r in utf8.string_to_runes(input) {
			waypoint := code_to_distance(r)
			distance := waypoint - current_position
			if distance < 1 do distance += 6
			distance_traveled += distance
			current_position += distance
			current_position %= 6
		}
	}

	if distance_traveled < 0 {
		fmt.println("negative")
	}
}

code_to_distance :: proc(r: rune) -> int {
	switch r {
	case 'r':
		return 0
	case 'o':
		return 1
	case 'y':
		return 2
	case 'g':
		return 3
	case 'b':
		return 4
	case 'v':
		return 5
	case:
		return -1
	}
}

main_v0 :: proc() {
	metrics.begin_profiler()

	code_to_distance: map[rune]int
	{
		metrics.profile("map alloc")
		code_to_distance = map[rune]int {
			'r' = 0,
			'o' = 1,
			'y' = 2,
			'g' = 3,
			'b' = 4,
			'v' = 5,
		}
	}

	current_position: int
	distance_traveled: int

	{
		metrics.profile("calc loop")
		for r in utf8.string_to_runes(input) {
			waypoint := code_to_distance[r]
			distance := waypoint - current_position
			if distance < 1 do distance += 6
			distance_traveled += distance
			current_position += distance
			current_position %= 6
		}
	}
}
