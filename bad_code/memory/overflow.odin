// odin run -debug -sanitize:address -file overflow.odin
package main

import "core:mem"

main :: proc() {
	raw, _ := mem.alloc(128)
	defer free(raw)

	buf := ([^]u8)(raw)
	buf[135] = 42 // buffer overflow (note 128 didn't trigger ASan on macOS)
}
