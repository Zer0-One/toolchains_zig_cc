// Copyright 2026 toolchains_zig_cc contributors
// Licensed under the MIT License

// Only the stand-in SDK has <fake_sdk.h> and libfakesdk.
#include <fake_sdk.h>

int main(void) { return fake_sdk_answer() == 42 ? 0 : 1; }
