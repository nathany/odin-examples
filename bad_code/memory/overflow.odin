// On Windows:
//    export ASAN_OPTIONS=windows_hook_rtl_allocators=true
//
// odin run -debug -sanitize:address -file overflow.odin
package main

import "core:mem"

main :: proc() {
	raw, _ := mem.alloc(128)
	defer free(raw)

	buf := ([^]u8)(raw)
	buf[128] = 42 // sadly didn't trigger ASan on macOS or Windows (opened issue #8922)

	i: u64 = 135 // using an unsigned integer index would avoid buffer under runs
	buf[i] = 42 // buffer overflow
}
