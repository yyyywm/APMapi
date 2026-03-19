#!/bin/bash
#
# ArduPilot API Documentation Build Script (Sphinx + Breathe)
#
# Usage:
#   ./build.sh                 # Use default path
#   ./build.sh /path/to/libs  # Specify custom source path
#

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
DOCS_DIR="$PROJECT_ROOT/docs"
BUILD_DIR="$PROJECT_ROOT/build"

cd "$DOCS_DIR"

# Default source path (pointing to ardupilot libraries)
SOURCE_PATH=${1:-$PROJECT_ROOT/../ardupilot/libraries}

if [ ! -d "$SOURCE_PATH" ]; then
    echo "Error: Source path does not exist: $SOURCE_PATH"
    exit 1
fi

echo "Step 1: Generating Doxygen XML..."
mkdir -p "$BUILD_DIR/output-xml"
sed "s|%INPUT_PATH%|$SOURCE_PATH|g" "$SCRIPT_DIR/Doxyfile.xml" > "$SCRIPT_DIR/Doxyfile"
doxygen "$SCRIPT_DIR/Doxyfile"

# Move XML output to correct location (Doxygen outputs to src/output-xml)
if [ -d "$SCRIPT_DIR/output-xml" ]; then
    mv "$SCRIPT_DIR/output-xml"/* "$BUILD_DIR/output-xml/" 2>/dev/null || true
fi

echo "Step 2: Building Sphinx documentation..."
sphinx-build -b html . "$BUILD_DIR/html"

echo ""
echo "Done! Open $BUILD_DIR/html/index.html to view the documentation."
