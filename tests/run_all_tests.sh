#!/bin/bash
################################################################################
# Hack-Android Test Runner
#
# Runs all tests to validate the installation
################################################################################

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RESET='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TESTS_PASSED=0
TESTS_FAILED=0

# ============================================================================
# FUNCTIONS
# ============================================================================

run_test() {
    local test_name=$1
    local test_script=$2

    echo ""
    echo -e "${BLUE}═══════════════════════════════════════════════════════════${RESET}"
    echo -e "${BLUE}Running: $test_name${RESET}"
    echo -e "${BLUE}═══════════════════════════════════════════════════════════${RESET}"

    if bash "$test_script"; then
        echo -e "${GREEN}✓ $test_name passed${RESET}"
        ((TESTS_PASSED++))
    else
        echo -e "${RED}✗ $test_name failed${RESET}"
        ((TESTS_FAILED++))
    fi
}

# ============================================================================
# MAIN
# ============================================================================

main() {
    clear

    echo -e "${BLUE}"
    echo "╔════════════════════════════════════════════════════════════╗"
    echo "║  Hack-Android Framework - Complete Test Suite             ║"
    echo "╚════════════════════════════════════════════════════════════╝"
    echo -e "${RESET}"

    echo ""
    echo "This will test all components of Hack-Android"
    echo ""

    # Check if we have test scripts
    if [ ! -f "$SCRIPT_DIR/test_dependencies.sh" ]; then
        echo -e "${RED}Error: test_dependencies.sh not found${RESET}"
        exit 1
    fi

    # Run tests
    run_test "Dependency Tests" "$SCRIPT_DIR/test_dependencies.sh"

    # Summary
    echo ""
    echo -e "${BLUE}════════════════════════════════════════════════════════════${RESET}"
    echo "Test Summary:"
    echo -e "  ${GREEN}Passed: $TESTS_PASSED${RESET}"
    echo -e "  ${RED}Failed: $TESTS_FAILED${RESET}"
    echo -e "${BLUE}════════════════════════════════════════════════════════════${RESET}"
    echo ""

    if [ $TESTS_FAILED -eq 0 ]; then
        echo -e "${GREEN}✓ All tests passed!${RESET}"
        echo ""
        echo "System is ready to use. Run:"
        echo "  sudo ../hack-android.sh"
        echo ""
        return 0
    else
        echo -e "${RED}✗ Some tests failed${RESET}"
        echo ""
        echo "Please fix the issues above and run tests again:"
        echo "  bash run_all_tests.sh"
        echo ""
        return 1
    fi
}

main "$@"
