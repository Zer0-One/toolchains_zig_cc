// Copyright 2026 toolchains_zig_cc contributors
// Licensed under the MIT License

// A loadable module: host_value is left undefined and bound to the host's at
// load time (-undefined dynamic_lookup).
int host_value(void);

int module_value(void) { return host_value() + 1; }
