#!/bin/sh
# Simple functional test suite for portable-hexdump

# Force NO_COLOR for consistent test output
export NO_COLOR=1

# Colors for output (test runner itself)
if [ -n "$TERM" ] && [ "$TERM" != "dumb" ]; then
    GREEN='\033[0;32m'
    RED='\033[0;31m'
    NC='\033[0m'
else
    GREEN=''
    RED=''
    NC=''
fi

FAILED=0

# Helper to run a test
# Usage: run_test <name> <input_cmd> <expected_output_file> [args...]
run_test() {
    name=$1
    input_cmd=$2
    expected_file=$3
    shift 3
    
    echo "Running test: $name"
    # shellcheck disable=SC2086
    eval "$input_cmd" | ./portable-hexdump "$@" | tr -d '\r' > "test_output"
    
    if diff "$expected_file" "test_output" > /dev/null; then
        echo "${GREEN}PASS${NC}"
    else
        echo "${RED}FAIL${NC}"
        echo "Diff:"
        diff -u "$expected_file" "test_output"
        FAILED=1
    fi
    rm -f test_output
}

# Test 1: Exactly 16 bytes (no padding)
# 16 bytes * 3 chars = 48 chars. Ends in a space.
# Total 3 spaces before '|' (1 from string, 2 from printf format)
printf "00000000  30 31 32 33 34 35 36 37 38 39 61 62 63 64 65 66   |0123456789abcdef|\n" > exp_16
run_test "Exactly 16 bytes" "printf '0123456789abcdef'" exp_16

# Test 2: Exactly 8 bytes with -w 8
# 8 bytes * 3 chars = 24 chars. Ends in a space.
# Total 3 spaces before '|'
printf "00000000  30 31 32 33 34 35 36 37   |01234567|\n" > exp_8
run_test "Exactly 8 bytes (-w 8)" "printf '01234567'" exp_8 -w 8

# Test 3: 4 bytes with -w 8 (4 bytes padding)
# 4 bytes * 3 = 12 chars.
# padding to 24 chars = 12 spaces.
# total spaces = 1 (trailing) + 12 (padding) + 2 (format) = 15 spaces
printf "00000000  30 31 32 33               |0123    |\n" > exp_4
run_test "4 bytes (-w 8)" "printf '0123'" exp_4 -w 8

# Cleanup
rm -f exp_16 exp_8 exp_4

if [ $FAILED -ne 0 ]; then
    echo "${RED}Some tests failed!${NC}"
    exit 1
else
    echo "${GREEN}All tests passed!${NC}"
    exit 0
fi
