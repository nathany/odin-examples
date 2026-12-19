// odin run -debug -sanitize:address -file uaf.odin
package main

import "core:debug/trace"

main :: proc() {
	// the tracking allocator won't actually help in this case
	track: trace.Tracking_Allocator
	trace.tracking_allocator_init(&track, context.allocator)
	defer trace.tracking_allocator_destroy(&track)

	context.allocator = trace.tracking_allocator(&track)
	defer trace.tracking_allocator_print_results(&track)

	buf := new([100]u8, context.allocator)
	buf[0] = 42
	free(buf)

	buf[0] = 7 // oops
}
