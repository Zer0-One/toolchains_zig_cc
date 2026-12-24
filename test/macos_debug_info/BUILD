# Copyright 2026 toolchains_zig_cc contributors
# Licensed under the MIT License

# Tests that macOS objects get no debug info outside dbg, as with Apple clang:
# zig cc emits DWARF unless told otherwise.

load("@rules_cc//cc:cc_library.bzl", "cc_library")
load("@rules_go//go:def.bzl", "go_test")
load("@toolchains_zig_cc//rules:platform.bzl", "platform_binary")

cc_library(
    name = "lib",
    srcs = ["lib.c"],
    tags = ["manual"],
)

# lib.c's object file.
filegroup(
    name = "lib_object",
    srcs = [":lib"],
    output_group = "compilation_outputs",
    tags = ["manual"],
)

platform_binary(
    name = "lib_object_darwin_arm64",
    src = ":lib_object",
    platform = "//platform:darwin_arm64",
    tags = ["darwin_c"],
)

go_test(
    name = "macos_debug_info_test",
    srcs = ["macos_debug_info_test.go"],
    data = [":lib_object_darwin_arm64"],
    env = {
        "OBJECT": "$(rlocationpath :lib_object_darwin_arm64)",
    },
    deps = ["@rules_go//go/runfiles"],
)
