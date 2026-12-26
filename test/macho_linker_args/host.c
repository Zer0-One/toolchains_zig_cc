// Copyright 2026 toolchains_zig_cc contributors
// Licensed under the MIT License

// A host program that loads a module, which calls back into the host.

#include <dlfcn.h>
#include <stdio.h>

// Called by the module only. Zig's linker garbage-collects the globals nothing
// in an optimized executable references, -export_dynamic or not, so it is
// marked used.
__attribute__((used)) int host_value(void) { return 42; }

int main(int argc, char **argv) {
    if (argc < 2) {
        fprintf(stderr, "usage: %s <module>\n", argv[0]);
        return 1;
    }
    void *module = dlopen(argv[1], RTLD_NOW);
    if (module == NULL) {
        fprintf(stderr, "dlopen: %s\n", dlerror());
        return 1;
    }
    int (*module_value)(void) = (int (*)(void))dlsym(module, "module_value");
    if (module_value == NULL) {
        fprintf(stderr, "dlsym: %s\n", dlerror());
        return 1;
    }
    printf("%d\n", module_value());
    return 0;
}
