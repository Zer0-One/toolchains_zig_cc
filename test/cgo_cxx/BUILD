# Copyright 2026 toolchains_zig_cc contributors
# Licensed under the MIT License

load("@rules_go//go:def.bzl", "go_library", "go_test")

go_library(
    name = "cgo_cxx",
    srcs = [
        "greeting.cc",
        "greeting.go",
        "greeting.h",
    ],
    cgo = True,
    importpath = "github.com/Zer0-One/toolchains_zig_cc/test/cgo_cxx",
    visibility = ["//visibility:private"],
)

go_test(
    name = "cgo_cxx_test",
    srcs = ["greeting_test.go"],
    embed = [":cgo_cxx"],
)
