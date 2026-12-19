package main

import "core:fmt"

main :: proc() {
	x: i32 = 2147483648
	if x > 0 {
		fmt.print("true\n")
	} else {
		fmt.print("false\n")
	}
}
