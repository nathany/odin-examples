// odin run -debug -sanitize:address -file overflow.odin
package main

import "core:mem"

main :: proc() {
	raw, _ := mem.alloc(128)
	defer free(raw)

	buf := ([^]u8)(raw)
	i: u64 = 135 // using an unsigned integer index would avoid buffer underruns
	buf[i] = 42 // buffer overflow (note buf[128] didn't trigger ASan on macOS)
}
