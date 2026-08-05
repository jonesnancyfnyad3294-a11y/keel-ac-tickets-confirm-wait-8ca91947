---
name: to-spec
description: 把敲定的需求写成契约；当需求敲定、需要产出契约时使用
---

需求敲定后，把它写成契约文件与实现骨架，供切片拆分与开发引用。契约分四类：进程内接口、跨进程接口、事件、验收；接口按进程边界区分，事件与验收不随进程边界变化

## 流程

1. **核对范围**：读 `docs/product.md`，需求逐条确认在范围内；文件缺失时按 [product.template.md](./assets/product.template.md) 产出；超出范围或与非目标冲突时回 `/grilling` 重启共识，不自行更新上层文档；确认语言构建配置就绪（build 命令可跑、测试可跑），缺失时提示先运行 `/configure-project`
2. **确认进程边界**：受影响模块同进程还是跨进程，从对话共识读取，缺失时问用户；接口类型由进程边界决定
3. **设计契约**：先读现有契约与 `context.md` 词汇表，接口与命名沿用领域语言；结构对齐 `docs/project-structure.md`，设计判断按 [contract-standards.md](./references/contract-standards.md)
4. **定归属与命名**：每份契约归属唯一模块，就近分为进程内契约 crate 或提升到 `contracts/`；命名遵循 `docs/project-structure.md` 的约定
5. **产出**：按 [contract-standards.md](./references/contract-standards.md) 的骨架与验收写法一次性写出契约文件与实现骨架，验收模板见 [feature.template.md](./assets/feature.template.md)
6. **提交审查**：契约与骨架提交 PR，审查合入 main 后契约冻结，才可进入切片拆分

## 完成标准

- 需求行为逐条体现在契约上，验收场景覆盖主路径、异常与边界
- 契约类型与进程边界一致
- 每份契约归属唯一模块，路径与命名已定
- 非目标没有进入任何契约
- 实现骨架已产出，接口签名齐全，实现留占位并标 TODO
- 契约与骨架已合入 main
