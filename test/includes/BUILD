# Copyright 2026 toolchains_zig_cc contributors
# Licensed under the MIT License

# Tests the header aliases of @zig_sdk: :lib_include, clang's builtin headers,
# and :<target>_includes, the headers zig cc compiles a target against.

load("@rules_go//go:def.bzl", "go_library", "go_test")
load("@toolchains_zig_cc//toolchain/private:defs.bzl", "target_structs")

# Every alias resolves.
filegroup(
    name = "all_includes",
    srcs = ["@zig_sdk//:lib_include"] + [
        "@zig_sdk//:{}_includes".format(t.zigtarget)
        for t in target_structs()
    ],
)

# Each alias brings a header it stands for, path relative to the Zig SDK.
[
    go_test(
        name = "test_{}".format(alias),
        data = [
            "@zig_sdk//:zig",
            "@zig_sdk//:{}".format(alias),
        ],
        embed = [":includes_test"],
        env = {
            "HEADER": header,
            "ZIG": "$(rlocationpath @zig_sdk//:zig)",
        },
    )
    for alias, header in [
        ("lib_include", "lib/include/stddef.h"),
        ("x86_64-linux-gnu.2.28_includes", "lib/libc/include/x86-linux-gnu/gnu/stubs-64.h"),
        ("aarch64-linux-musl_includes", "lib/libc/include/aarch64-linux-musl/bits/signal.h"),
        ("aarch64-macos-none_includes", "lib/libc/include/any-darwin-any/stdio.h"),
        ("x86_64-windows-gnu_includes", "lib/libc/include/any-windows-any/windows.h"),
        ("wasm32-wasi-musl_includes", "lib/libc/include/wasm-wasi-musl/stdio.h"),
    ]
]

go_library(
    name = "includes_test",
    srcs = ["includes_test.go"],
    deps = ["@rules_go//go/runfiles"],
)
