#!/usr/bin/env python3
# 写入项目结构总览（assets/docs/project-structure.template.md），不覆盖已存在的
# 示例：python3 setup-project-structure.py
from __future__ import annotations

from lib import (
    ActionError,
    PROJECT_STRUCTURE_ITEM,
    PROJECT_STRUCTURE_PATH,
    SKILL_DIR,
    emit,
    install_file,
    run_entrypoint,
)

# 模板来源与产物路径同一处约定，避免散落写死
TEMPLATE = SKILL_DIR / "assets/docs/project-structure.template.md"

def main() -> int:
    if not TEMPLATE.is_file():
        raise ActionError(PROJECT_STRUCTURE_ITEM, "template asset missing")
    status = install_file(TEMPLATE, PROJECT_STRUCTURE_PATH, PROJECT_STRUCTURE_ITEM)
    emit(
        status,
        PROJECT_STRUCTURE_ITEM,
        "installed" if status == "created" else "unchanged",
    )
    return 0

if __name__ == "__main__":
    run_entrypoint(main)
