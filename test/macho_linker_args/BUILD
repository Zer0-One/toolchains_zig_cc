# Copyright 2026 toolchains_zig_cc contributors
# Licensed under the MIT License

# Tests that macOS links accept the ld64 flags that Zig's Mach-O linker rejects
# (-export_dynamic, -oso_prefix, -bind_at_load, -single_module) or crashes on
# (-bundle), which the zig-wrapper drops or rewrites for macOS targets.
#
# The links run on every host. On a macOS host of the same architecture, the
# test checks that the host program loads the module and that the module binds
# to the host's symbols.

load("@rules_cc//cc:cc_binary.bzl", "cc_binary")
load("@rules_go//go:def.bzl", "go_library", "go_test")
load("@toolchains_zig_cc//rules:platform.bzl", "platform_binary")

cc_binary(
    name = "host",
    srcs = ["host.c"],
    linkopts = [
        "-Wl,-export_dynamic",
        "-Wl,-oso_prefix,.",
        "-bind_at_load",
    ],
    tags = ["manual"],
)

# A loadable module, linked with -bundle as libtool does.
cc_binary(
    name = "module.so",
    srcs = ["module.c"],
    linkopts = [
        "-bundle",
        "-undefined",
        "dynamic_lookup",
        "-Xlinker",
        "-single_module",
    ],
    tags = ["manual"],
)

[
    (
        platform_binary(
            name = "host_{}".format(name),
            src = "host",
            platform = "//platform:{}".format(name),
            tags = ["darwin_c"],
        ),
        platform_binary(
            name = "module_{}".format(name),
            src = "module.so",
            platform = "//platform:{}".format(name),
            tags = ["darwin_c"],
        ),
        go_test(
            name = "test_{}".format(name),
            data = [
                ":host_{}".format(name),
                ":module_{}".format(name),
            ],
            embed = [":macho_linker_args_test"],
            env = {
                "HOST": "$(rlocationpath :host_{})".format(name),
                "MODULE": "$(rlocationpath :module_{})".format(name),
            },
            target_compatible_with = [
                "@platforms//os:macos",
                "@platforms//cpu:{}".format(cpu),
            ],
        ),
    )
    for name, cpu in [
        ("darwin_amd64", "x86_64"),
        ("darwin_arm64", "aarch64"),
    ]
]

go_library(
    name = "macho_linker_args_test",
    srcs = ["macho_linker_args_test.go"],
    deps = ["@rules_go//go/runfiles"],
)
