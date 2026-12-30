default:
    @just --list

# Z-Platform manages launchd and the per-project staging directory.
zp_root := env("ZP_ROOT", "../Z-Platform")

dev:
    zp start grant

test:
    python3 -B "{{zp_root}}/recipe.py" test scripts/policy.ts Tests/policy_test.ts

lint:
    deno check scripts/policy.ts
    bash -n grant

build:
    python3 -B "{{zp_root}}/stage_mac.py" build
    python3 -B "{{zp_root}}/recipe.py" stage

install:
    python3 -B "{{zp_root}}/stage_mac.py" install
    python3 -B "{{zp_root}}/recipe.py" install

clean:
    python3 -B "{{zp_root}}/recipe.py" clean

# The test recipe runs this target in a disposable checkout.
_zp-test:
    test -n "$ZP_TEST_HOME" && test "$HOME" = "$ZP_TEST_HOME"
    deno test Tests/policy_test.ts
