#!/bin/bash
################################################################################
# Example 2: APK Analysis
#
# This example shows how to analyze APK files and extract information
################################################################################

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RESET='\033[0m'

print_info() { echo -e "${BLUE}[*]${RESET} $1"; }
print_success() { echo -e "${GREEN}[✓]${RESET} $1"; }
print_error() { echo -e "${RED}[✗]${RESET} $1"; }

# ============================================================================
# FUNCTIONS
# ============================================================================

analyze_apk() {
    local apk=$1

    if [ ! -f "$apk" ]; then
        print_error "File not found: $apk"
        return 1
    fi

    if [ "${apk##*.}" != "apk" ]; then
        print_error "Not an APK file: $apk"
        return 1
    fi

    clear
    echo -e "${BLUE}"
    echo "╔════════════════════════════════════════════════════════════╗"
    echo "║  EXAMPLE 2: APK Analysis                                  ║"
    echo "╚════════════════════════════════════════════════════════════╝"
    echo -e "${RESET}"

    print_info "Analyzing: $apk"
    echo ""

    # File information
    echo "File Information:"
    echo "  Path: $apk"
    echo "  Size: $(du -h "$apk" | cut -f1)"
    echo "  Type: $(file "$apk" | cut -d' ' -f2-)"
    echo "  MD5: $(md5sum "$apk" | cut -d' ' -f1)"
    echo "  SHA256: $(sha256sum "$apk" | cut -d' ' -f1)"
    echo ""

    # APK structure
    echo "APK Structure:"
    local file_count=$(unzip -l "$apk" 2>/dev/null | tail -1 | awk '{print $2}')
    echo "  Total files: $file_count"
    echo ""

    # Try to extract package name with aapt
    if command -v aapt &> /dev/null; then
        echo "APK Manifest Information (via aapt):"
        if aapt dump badging "$apk" 2>/dev/null | head -20 | while read line; do
            echo "  $line"
        done; then
            echo ""
        fi
    elif command -v aapt2 &> /dev/null; then
        print_info "aapt2 available (use it for detailed analysis)"
        echo ""
    else
        print_info "aapt/aapt2 not available (install android-framework-res for more details)"
        echo ""
    fi

    # List main directories
    echo "Main Directories in APK:"
    unzip -l "$apk" 2>/dev/null | grep "/" | cut -d'/' -f1 | sort -u | head -10 | while read dir; do
        [ -n "$dir" ] && echo "  - $dir/"
    done
    echo ""

    print_success "Analysis complete"
    echo ""
}

# ============================================================================
# MAIN
# ============================================================================

main() {
    # Check for APK argument
    if [ $# -eq 0 ]; then
        echo "Usage: $0 <apk_file>"
        echo ""
        echo "Example:"
        echo "  $0 ../output/example_payload.apk"
        echo "  $0 /path/to/facebook.apk"
        exit 1
    fi

    # Analyze
    analyze_apk "$1"
}

main "$@"
