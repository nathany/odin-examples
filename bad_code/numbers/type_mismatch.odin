package main

import "core:fmt"

main :: proc() {
	a: uint = 0
	b: int = -1
	// Zig allows signed/unsigned comparisons, but (a > b) does this:
	// if (b < 0 || a > uint(b)) {
	if (a > b) {
		fmt.println("a > b")
	} else {
		fmt.println("b > a")
	}
}
