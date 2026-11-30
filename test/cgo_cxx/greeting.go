// Copyright 2026 toolchains_zig_cc contributors
// Licensed under the MIT License

package cgo_cxx

// #include "greeting.h"
import "C"

func GreetingLength() int {
	return int(C.greeting_length())
}
