load("@toolchains_zig_cc//toolchain:defs.bzl", zig_toolchains = "toolchains")

_exec_platform = tag_class(
    attrs = {
        "os": attr.string(
            values = ["linux", "windows", "macos"],
            mandatory = True,
        ),
        "arch": attr.string(
            values = ["amd64", "arm64"],
            mandatory = True,
        ),
    },
    doc = "Zig execution platform tuple",
)

_extra_target_settings = tag_class(
    attrs = {
        "settings": attr.label_list(),
    },
    doc = "Each setting is added to every toolchain to make them more restrictive",
)

_extra_target_compatible_with = tag_class(
    attrs = {
        "constraints": attr.label_list(),
    },
    doc = "Extra constraints added to every toolchain's `target_compatible_with`",
)

_extra_exec_compatible_with = tag_class(
    attrs = {
        "constraints": attr.label_list(),
    },
    doc = "Extra constraints added to every toolchain's `exec_compatible_with`",
)

_macos_sdk = tag_class(
    attrs = {
        "root": attr.label(
            mandatory = True,
            doc = "A target in the macOS SDK's root package. `{sdk}` in `copts` and `linkopts` " +
                  "expands to that package's path from the execution root.",
        ),
        "copts": attr.string_list(doc = "Added to the C and C++ compile actions for a macOS target, e.g. `-idirafter {sdk}/usr/include`."),
        "linkopts": attr.string_list(doc = "Added to the link actions for a macOS target, e.g. `-L{sdk}/usr/lib`."),
        "compiler_files": attr.label_list(doc = "Inputs of the compile actions for a macOS target."),
        "linker_files": attr.label_list(doc = "Inputs of the link actions for a macOS target."),
    },
    doc = "A macOS SDK for the macOS targets, for code that Zig's own headers and libraries " +
          "don't cover. At most one, in the root module.",
)

def _macos_sdk_config(tags):
    if not tags:
        return None
    if len(tags) > 1:
        fail("toolchains.macos_sdk: at most one tag")
    tag = tags[0]
    root = "/".join([p for p in [tag.root.workspace_root, tag.root.package] if p])
    return struct(
        copts = [o.replace("{sdk}", root) for o in tag.copts],
        linkopts = [o.replace("{sdk}", root) for o in tag.linkopts],
        compiler_files = [str(f) for f in tag.compiler_files],
        linker_files = [str(f) for f in tag.linker_files],
    )

def _toolchains_impl(mctx):
    exec_platforms = {}
    root_direct_deps = []
    root_direct_dev_deps = []
    is_non_dev_dependency = mctx.root_module_has_non_dev_dependency
    extra_exec_compatible_with = []
    extra_target_compatible_with = []
    extra_target_settings = []

    for mod in mctx.modules:
        if mod.is_root:
            for ep in mod.tags.exec_platform:
                _archs = exec_platforms.get(ep.os, list())
                if ep.arch not in _archs:
                    _archs.append(ep.arch)
                exec_platforms[ep.os] = _archs

            for tag in mod.tags.extra_target_settings:
                extra_target_settings += tag.settings

            for tag in mod.tags.extra_exec_compatible_with:
                extra_exec_compatible_with += tag.constraints

            for tag in mod.tags.extra_target_compatible_with:
                extra_target_compatible_with += tag.constraints

            repos = zig_toolchains(
                exec_platforms = exec_platforms,
                extra_exec_compatible_with = extra_exec_compatible_with,
                extra_target_compatible_with = extra_target_compatible_with,
                extra_target_settings = extra_target_settings,
                macos_sdk = _macos_sdk_config(mod.tags.macos_sdk),
            )

            root_direct_deps = list(repos.public) if is_non_dev_dependency else []
            root_direct_dev_deps = list(repos.public) if not is_non_dev_dependency else []

    return mctx.extension_metadata(
        root_module_direct_deps = root_direct_deps,
        root_module_direct_dev_deps = root_direct_dev_deps,
        reproducible = True,
    )

toolchains = module_extension(
    implementation = _toolchains_impl,
    tag_classes = {
        "exec_platform": _exec_platform,
        "extra_exec_compatible_with": _extra_exec_compatible_with,
        "extra_target_compatible_with": _extra_target_compatible_with,
        "extra_target_settings": _extra_target_settings,
        "macos_sdk": _macos_sdk,
    },
)
