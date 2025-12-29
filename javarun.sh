#!/bin/bash

# Script to automatically compile and run Java code
# Author: Jostin Soza
# Usage: ./javarun [filename.java]

# Output colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to display help
show_help() {
  echo -e "${GREEN}Usage: javarun [option]${NC}"
  echo "Options:"
  echo "  [filename.java]       Compiles and runs the specific file"
  echo "  -c, --clean           Deletes .class files"
  echo "  -h, --help            Shows this help message"
  echo "  -v, --verbose         Shows detailed information"
  echo ""
  echo "If no file is specified, it automatically searches for a .java file with a main method."
}

# Variables
VERBOSE=false
CLEAN=false
SPECIFIC_FILE=""

# Process arguments
while [[ $# -gt 0 ]]; do
  case $1 in
  -h | --help)
    show_help
    exit 0
    ;;
  -v | --verbose)
    VERBOSE=true
    shift
    ;;
  -c | --clean)
    CLEAN=true
    shift
    ;;
  -*)
    echo -e "${RED}Error: Unknown option $1${NC}"
    show_help
    exit 1
    ;;
  *)
    SPECIFIC_FILE="$1"
    shift
    ;;
  esac
done

# Clean .class files if requested
if [ "$CLEAN" = true ]; then
  echo -e "${YELLOW}Cleaning .class files...${NC}"
  find . -name "*.class" -type f -delete
  echo -e "${GREEN}✓ .class files deleted${NC}"
  exit 0
fi

# Find Java file
find_java_file() {
  if [ -n "$SPECIFIC_FILE" ]; then
    if [ -f "$SPECIFIC_FILE" ]; then
      echo "$SPECIFIC_FILE"
    else
      echo -e "${RED}Error: File '$SPECIFIC_FILE' not found${NC}"
      exit 1
    fi
  else
    # Search for .java files with a main method
    for file in *.java; do
      if [ -f "$file" ]; then
        if grep -q "public static void main" "$file"; then
          echo "$file"
          return 0
        fi
      fi
    done

    # If not found in current directory, search recursively
    found_file=$(find . -name "*.java" -type f | head -1)
    if [ -n "$found_file" ]; then
      echo "$found_file"
    else
      echo ""
    fi
  fi
}

# Get the Java file
JAVA_FILE=$(find_java_file)

if [ -z "$JAVA_FILE" ]; then
  echo -e "${RED}Error: No .java file with a main method was found${NC}"
  exit 1
fi

echo -e "${BLUE}File found: $JAVA_FILE${NC}"

# Get class name (without extension)
CLASS_NAME=$(basename "$JAVA_FILE" .java)

if [ "$VERBOSE" = true ]; then
  echo -e "${YELLOW}Compiling $JAVA_FILE...${NC}"
fi

# Compile
javac "$JAVA_FILE"

if [ $? -ne 0 ]; then
  echo -e "${RED}✗ Compilation error${NC}"
  exit 1
fi

echo -e "${GREEN}✓ Compilation successful${NC}"

if [ "$VERBOSE" = true ]; then
  echo -e "${YELLOW}Running $CLASS_NAME...${NC}"
  echo "------------------------------"
fi

# Run
java "$CLASS_NAME"

EXIT_CODE=$?

if [ $EXIT_CODE -ne 0 ]; then
  echo -e "${RED}✗ Program terminated with error code: $EXIT_CODE${NC}"
else
  echo -e "${GREEN}✓ Program executed successfully${NC}"
fi

exit $EXIT_CODE
