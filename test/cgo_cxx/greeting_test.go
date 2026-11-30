// Copyright 2026 toolchains_zig_cc contributors
// Licensed under the MIT License

package cgo_cxx

import "testing"

func TestGreetingLength(t *testing.T) {
	if got := GreetingLength(); got != 12 {
		t.Errorf("expected 12, got %d", got)
	}
}
