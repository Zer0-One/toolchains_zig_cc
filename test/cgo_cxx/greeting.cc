// Copyright 2026 toolchains_zig_cc contributors
// Licensed under the MIT License

// cgo compiles C++ sources with the C compiler Bazel gives it.
#include <string>

#include "greeting.h"

unsigned greeting_length(void) { return std::string("hello, world").size(); }
