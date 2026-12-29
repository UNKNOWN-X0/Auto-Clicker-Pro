#!/bin/bash
# The quick checks: syntax of every Python file, the unit tests, then Pylint
# (errors only). The Checks workflow runs this same file on each Python version.
# Every check runs; exit 1 when any failed. PYTHON picks the interpreter.
set -u
cd "$(dirname "$0")/.." || exit 1
py=${PYTHON:-python3}
version=$("$py" -c 'import platform; print(platform.python_version())') || exit 1
files=$(git ls-files '*.py') || exit 1
failed=0

check() { # check <name> <command...>
  local name=$1 start=$SECONDS result=PASS out
  shift
  out=$("$@" 2>&1) || { result=FAIL; failed=1; }
  printf '%s  %s  %ss\n' "$result" "$name" "$((SECONDS - start))"
  [ "$result" = PASS ] || printf '%s\n' "$out"
}

# compile() finds syntax errors without writing .pyc files into the repo.
syntax() {
  "$py" -c 'import sys, tokenize
for name in sys.argv[1:]:
    compile(tokenize.open(name).read(), name, "exec")' $files
}

check "syntax (Python $version)" syntax
check "unit tests (Python $version)" "$py" -m unittest discover -s tests
# Pylint is optional on a local machine. On GitHub (CI is set) it must run.
if "$py" -c 'import pylint' 2>/dev/null || [ -n "${CI:-}" ]; then
  check "pylint errors (Python $version)" "$py" -m pylint --errors-only $files
else
  echo "SKIP  pylint  not installed"
fi
exit $failed
