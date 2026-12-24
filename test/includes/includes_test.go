// Copyright 2026 toolchains_zig_cc contributors
// Licensed under the MIT License

// Tests that a header alias of @zig_sdk brings $HEADER, a path relative to
// the Zig SDK, into the runfiles.
package includes_test

import (
	"os"
	"path"
	"testing"

	"github.com/bazelbuild/rules_go/go/runfiles"
)

func TestHeader(t *testing.T) {
	// The Zig SDK's root, where the zig binary is.
	sdk := path.Dir(os.Getenv("ZIG"))
	header := os.Getenv("HEADER")

	p, err := runfiles.Rlocation(path.Join(sdk, header))
	if err != nil {
		t.Fatalf("locate %s: %v", header, err)
	}
	if _, err := os.Stat(p); err != nil {
		t.Errorf("%s is not in the runfiles: %v", header, err)
	}
}
