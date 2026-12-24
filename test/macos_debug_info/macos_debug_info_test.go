// Copyright 2026 toolchains_zig_cc contributors
// Licensed under the MIT License

// Tests that macOS objects get no debug info outside dbg, as with Apple
// clang: zig cc emits DWARF unless told otherwise.
package macos_debug_info_test

import (
	"debug/macho"
	"os"
	"testing"

	"github.com/bazelbuild/rules_go/go/runfiles"
)

func TestNoDWARF(t *testing.T) {
	object, err := runfiles.Rlocation(os.Getenv("OBJECT"))
	if err != nil {
		t.Fatalf("locate object: %v", err)
	}

	f, err := macho.Open(object)
	if err != nil {
		t.Fatalf("open Mach-O: %v", err)
	}
	defer f.Close()

	for _, s := range f.Sections {
		if s.Seg == "__DWARF" {
			t.Errorf("object has debug info section %s,%s", s.Seg, s.Name)
		}
	}
}
