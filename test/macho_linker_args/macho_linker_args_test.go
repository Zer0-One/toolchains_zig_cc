// Copyright 2026 toolchains_zig_cc contributors
// Licensed under the MIT License

// Tests the zig-wrapper's workaround for ld64 flags that Zig's Mach-O linker
// rejects or crashes on: the module linked with -bundle loads in the host and
// binds to the host's symbols.
package macho_linker_args_test

import (
	"os"
	"os/exec"
	"strings"
	"testing"

	"github.com/bazelbuild/rules_go/go/runfiles"
)

func TestModule(t *testing.T) {
	host, err := runfiles.Rlocation(os.Getenv("HOST"))
	if err != nil {
		t.Fatalf("locate host: %v", err)
	}
	module, err := runfiles.Rlocation(os.Getenv("MODULE"))
	if err != nil {
		t.Fatalf("locate module: %v", err)
	}

	got, err := exec.Command(host, module).CombinedOutput()
	if err != nil {
		t.Fatalf("run %q %q: %v\n%s", host, module, err, got)
	}
	if want := "43"; strings.TrimSpace(string(got)) != want {
		t.Errorf("module_value() = %q, want %q", strings.TrimSpace(string(got)), want)
	}
}
