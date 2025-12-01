#!/usr/bin/env bash
# Schema validation script for dotagent outputs
# Usage: ./scripts/validate.sh <schema_name> <file_path>
# Example: ./scripts/validate.sh demand memory/reports/demand.yaml

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
SCHEMAS_DIR="$PROJECT_ROOT/schemas"

# Color output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

usage() {
    echo "Usage: $0 <schema_name> <file_path>"
    echo ""
    echo "Available schemas:"
    for schema in "$SCHEMAS_DIR"/*.schema.yaml; do
        name=$(basename "$schema" .schema.yaml)
        echo "  - $name"
    done
    echo ""
    echo "Examples:"
    echo "  $0 demand memory/reports/demand.yaml"
    echo "  $0 task-output memory/tasks/task-001/output.yaml"
    exit 1
}

if [ $# -lt 2 ]; then
    usage
fi

SCHEMA_NAME="$1"
FILE_PATH="$2"
SCHEMA_PATH="$SCHEMAS_DIR/$SCHEMA_NAME.schema.yaml"

# Validate inputs
if [ ! -f "$SCHEMA_PATH" ]; then
    echo -e "${RED}Error: Schema '$SCHEMA_NAME' not found${NC}"
    echo "Available schemas:"
    for schema in "$SCHEMAS_DIR"/*.schema.yaml; do
        name=$(basename "$schema" .schema.yaml)
        echo "  - $name"
    done
    exit 1
fi

if [ ! -f "$FILE_PATH" ]; then
    echo -e "${RED}Error: File '$FILE_PATH' not found${NC}"
    exit 1
fi

echo -e "${YELLOW}Validating${NC} $FILE_PATH against $SCHEMA_NAME schema..."

# Try uvx first (Python - handles YAML natively)
if command -v uvx &> /dev/null; then
    if uvx check-jsonschema --schemafile "$SCHEMA_PATH" "$FILE_PATH" 2>/dev/null; then
        echo -e "${GREEN}✓ Validation passed${NC}"
        exit 0
    else
        echo -e "${RED}✗ Validation failed${NC}"
        # Re-run to show errors
        uvx check-jsonschema --schemafile "$SCHEMA_PATH" "$FILE_PATH"
        exit 1
    fi
fi

# Fallback to bunx with ajv (requires converting YAML to JSON)
if command -v bunx &> /dev/null; then
    # Convert YAML schema and file to JSON for ajv
    TEMP_DIR=$(mktemp -d)
    trap "rm -rf $TEMP_DIR" EXIT

    # Use yq to convert YAML to JSON
    if command -v yq &> /dev/null; then
        yq -o=json "$SCHEMA_PATH" > "$TEMP_DIR/schema.json"
        yq -o=json "$FILE_PATH" > "$TEMP_DIR/data.json"

        if bunx ajv-cli validate -s "$TEMP_DIR/schema.json" -d "$TEMP_DIR/data.json" --strict=false 2>/dev/null; then
            echo -e "${GREEN}✓ Validation passed${NC}"
            exit 0
        else
            echo -e "${RED}✗ Validation failed${NC}"
            bunx ajv-cli validate -s "$TEMP_DIR/schema.json" -d "$TEMP_DIR/data.json" --strict=false --errors=text
            exit 1
        fi
    else
        echo -e "${RED}Error: yq required for bunx validation (to convert YAML to JSON)${NC}"
        echo "Install yq: https://github.com/mikefarah/yq"
        exit 1
    fi
fi

echo -e "${RED}Error: Neither uvx nor bunx found${NC}"
echo "Install one of:"
echo "  - uv (recommended): curl -LsSf https://astral.sh/uv/install.sh | sh"
echo "  - bun: curl -fsSL https://bun.sh/install | bash"
exit 1
