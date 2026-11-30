// Copyright 2026 toolchains_zig_cc contributors
// Licensed under the MIT License

// cgo puts <stddef.h> before a file's own feature macros, and Go's
// internal/testpty then defines _XOPEN_SOURCE 600. With libc++'s headers,
// musl's <features.h> has already defined it as 700.
#include <stddef.h>

#ifdef _LIBCPP_STDDEF_H
#error "C is compiled with libc++'s headers"
#endif

#define _XOPEN_SOURCE 600
#include <stdlib.h>

int main(void) { return 0; }
