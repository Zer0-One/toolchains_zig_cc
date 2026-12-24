# Copyright 2026 toolchains_zig_cc contributors
# Licensed under the MIT License

# Tests the toolchains.macos_sdk tag with the stand-in SDK in fake_sdk (see
# MODULE.bazel). Compiling main.c needs the SDK's header, which the tag's
# copts and compiler_files provide, and linking it needs the SDK's library
# stub, which the tag's linkopts and linker_files provide. The stub has no
# library behind it, so the binaries are only built, not run.

load("@rules_cc//cc:cc_binary.bzl", "cc_binary")
load("@toolchains_zig_cc//rules:platform.bzl", "platform_binary")

cc_binary(
    name = "main",
    srcs = ["main.c"],
    linkopts = ["-lfakesdk"],
    tags = ["manual"],
)

[
    platform_binary(
        name = "main_{}".format(name),
        src = "main",
        platform = platform,
        tags = ["darwin_c"],
    )
    for name, platform in [
        ("darwin_amd64", "//platform:darwin_amd64"),
        ("darwin_arm64", "//platform:darwin_arm64"),
    ]
]
