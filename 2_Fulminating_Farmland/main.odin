#+feature dynamic-literals
package main

import "../metrics"
import "core:fmt"
import "core:unicode/utf8"

input :: "brrgoooogrovgvrovoobovrrorogbbvbovrvvoobgvobrvorgbvorgbvooorrbbvbboorvrbrbbgoogorvogrgvvobvbovogvrogooobbgoggroorrobrvobvbborbboovobvgvgvobovrrovvgggrorobvrggorgoggrrovobgrborrorggrgvoborrbggvorgvgooobooogbrrgvvvgbovvbgrgobrvvogbrvvoggvgogbogbogvbrvorbvorvoobobvgobvgbvrgorbobrogggrgogovrobbrgrgrgogbgogvovbvboorgbvgbvvbogvrgggvorvoggvbrrrrgbvbgbboobborbovgogvoobgbgrborgooogvvrrbvovobbvgvgvbovovgbrvbggvrogrovvbgbvbgobobbrbrorrbobvbbgorogggoggggovrbbobvvrvvbbrogobgvrvrbrvgvvggoorrbbogbvrrrbbogrggoborgrobvoobbgvbgbgogvvbvbvbvrrvorbrbbbggvgbggggbvobobogrvvbrgrobvvgoggbbvrgbbrogrooobvoogoovbvovbvobovbgoobvogvovborvrvrorgooorbogggoooggogbrvvgovrbbvborovbbvrrbvvgoggrgvoggbrbobgoggorgbgvgggooovooroorobgooggbobogvoooggogorggorgovgovgoboooggbgoggbgogobrggrovgbrovrgvovvvorogoobgovbrvvogbvbrgborooogrbbovgrbborvorgvgbbooogrvgborvbgvvvrrboorggoggrorogbvroggobovvgbgvvbgrvrobovvrggbovvvrobboogovvgbgogvgbbgobbbbgbg"

main :: proc() {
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
