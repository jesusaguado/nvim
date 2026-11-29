#!/usr/bin/env python3
"""
Rewrite Python import statements after a file move.

Usage: update_imports.py <old_path> <new_path> <project_root>

Paths are absolute filesystem paths. The script rewrites all .py files under
project_root that import from old_module, updating them to import from
new_module. Prints the absolute path of each modified file to stdout.
"""
import sys
import re
from pathlib import Path


def path_to_module(abs_path: str, root: str) -> str:
    rel = Path(abs_path).relative_to(root)
    return str(rel.with_suffix("")).replace("/", ".")


def rewrite_file(path: Path, old: str, new: str) -> bool:
    text = path.read_text(encoding="utf-8")
    original = text

    # `import old` or `import old as X`
    text = re.sub(rf"(?m)^(\s*)import {re.escape(old)}(\b)", rf"\1import {new}\2", text)

    # `from old import X` and `from old.sub import X`
    text = re.sub(
        rf"(?m)^(\s*)from {re.escape(old)}(\s+import\b|\.)",
        lambda m: f"{m.group(1)}from {new}{m.group(2)}",
        text,
    )

    if text != original:
        path.write_text(text, encoding="utf-8")
        return True
    return False


def main():
    if len(sys.argv) != 4:
        sys.stderr.write("usage: update_imports.py <old_path> <new_path> <root>\n")
        sys.exit(1)

    old_path, new_path, root = sys.argv[1], sys.argv[2], sys.argv[3]
    old_module = path_to_module(old_path, root)
    new_module = path_to_module(new_path, root)

    if old_module == new_module:
        sys.exit(0)

    for py_file in Path(root).rglob("*.py"):
        if rewrite_file(py_file, old_module, new_module):
            print(str(py_file))


if __name__ == "__main__":
    main()
