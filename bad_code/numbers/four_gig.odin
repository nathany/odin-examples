package main

import "core:fmt"

main :: proc() {
	// This isn't an issue in Odin
	four_gigabytes: i64 = 1 << 32
	fmt.printfln("%v", four_gigabytes)
}
