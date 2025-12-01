#!/usr/bin/env bash
# Schema validation script for dotagent outputs
# Usage: ./scripts/validate.sh <schema_name> <file_path>
# Example: ./scripts/validate.sh demand memory/reports/demand.json

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
SCHEMAS_DIR="$PROJECT_ROOT/schemas"

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

usage() {
    echo "Usage: $0 <schema_name> <file_path>"
    echo ""
    echo "Validates a JSON file against a schema."
    echo ""
    echo "Available schemas:"
    for schema in "$SCHEMAS_DIR"/*.schema.json; do
        name=$(basename "$schema" .schema.json)
        echo "  - $name"
    done
    echo ""
    echo "Examples:"
    echo "  $0 demand memory/reports/demand.json"
    echo "  $0 task-output memory/tasks/task-001/output.json"
    exit 1
}

if [ $# -lt 2 ]; then
    usage
fi

SCHEMA_NAME="$1"
FILE_PATH="$2"
SCHEMA_PATH="$SCHEMAS_DIR/$SCHEMA_NAME.schema.json"

if [ ! -f "$SCHEMA_PATH" ]; then
    echo -e "${RED}Error: Schema '$SCHEMA_NAME' not found${NC}"
    echo "Available schemas:"
    for schema in "$SCHEMAS_DIR"/*.schema.json; do
        name=$(basename "$schema" .schema.json)
        echo "  - $name"
    done
    exit 1
fi

if [ ! -f "$FILE_PATH" ]; then
    echo -e "${RED}Error: File '$FILE_PATH' not found${NC}"
    exit 1
fi

# Verify file is valid JSON
if ! python3 -c "import json; json.load(open('$FILE_PATH'))" 2>/dev/null; then
    echo -e "${RED}Error: '$FILE_PATH' is not valid JSON${NC}"
    echo ""
    echo "Agent outputs must be compact JSON. Example:"
    echo '{"task_id":"001","status":"pre_complete","knowledge_updates":[],"reflection":{"what_worked":[],"what_failed":[],"patterns_noticed":[]}}'
    exit 1
fi

echo -e "${YELLOW}Validating${NC} $FILE_PATH against $SCHEMA_NAME schema..."

# Use uvx check-jsonschema (recommended)
if command -v uvx &> /dev/null; then
    if uvx check-jsonschema --schemafile "$SCHEMA_PATH" "$FILE_PATH" 2>/dev/null; then
        echo -e "${GREEN}✓ Validation passed${NC}"
        exit 0
    else
        echo -e "${RED}✗ Validation failed${NC}"
        echo ""
        uvx check-jsonschema --schemafile "$SCHEMA_PATH" "$FILE_PATH" 2>&1 || true
        exit 1
    fi
fi

# Fallback: Python with jsonschema
if command -v python3 &> /dev/null; then
    python3 - "$SCHEMA_PATH" "$FILE_PATH" <<'PYEOF'
import sys
import json

try:
    from jsonschema import validate, ValidationError
except ImportError:
    print("Error: jsonschema not installed. Run: pip install jsonschema")
    sys.exit(1)

schema_path = sys.argv[1]
data_path = sys.argv[2]

with open(schema_path) as f:
    schema = json.load(f)

with open(data_path) as f:
    data = json.load(f)

try:
    validate(instance=data, schema=schema)
    print("\033[0;32m✓ Validation passed\033[0m")
except ValidationError as e:
    print("\033[0;31m✗ Validation failed\033[0m")
    print(f"\nError: {e.message}")
    if e.absolute_path:
        print(f"Path: {' -> '.join(str(p) for p in e.absolute_path)}")
    sys.exit(1)
PYEOF
    exit $?
fi

echo -e "${RED}Error: Neither uvx nor python3 with jsonschema found${NC}"
echo "Install: curl -LsSf https://astral.sh/uv/install.sh | sh"
exit 1
