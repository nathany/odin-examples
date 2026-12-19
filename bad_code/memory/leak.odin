package main

import "core:debug/trace"
import "core:mem"

main :: proc() {
	// tracking allocator catches leaks and double frees
	track: trace.Tracking_Allocator
	trace.tracking_allocator_init(&track, context.allocator)
	defer trace.tracking_allocator_destroy(&track)

	context.allocator = trace.tracking_allocator(&track)
	defer trace.tracking_allocator_print_results(&track)

	buf, _ := mem.alloc(100)
	// free(buf)
	// free(buf)
}
