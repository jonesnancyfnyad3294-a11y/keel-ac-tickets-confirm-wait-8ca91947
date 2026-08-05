# 项目结构

> 状态：draft · 本文件是项目的结构总览，按实际工程裁剪模块与目录

## 目录结构

```text
context-map.md                      # 上下文关系
docs/
└── adr/                            # 全局架构决策

contracts/                          # 跨进程与对外契约
├── buf.yaml                        # buf 配置
├── buf.gen.yaml                    # buf 生成配置
├── ordering/
│   ├── v1/order_service.proto
│   └── v2/order_service.proto
└── events/
    └── order_placed.v1.json

crates/
├── shared-kernel/                  # 跨上下文共享的极小类型
├── ordering-api/                   # 进程内契约
├── ordering/
│   ├── context.md                  # 术语表
│   ├── docs/adr/                   # 上下文级决策
│   ├── src/
│   │   ├── domain/
│   │   ├── ports/
│   │   ├── adapters/
│   │   ├── features/
│   │   │   ├── confirm_order.rs
│   │   │   └── confirm_order/
│   │   │       ├── command.rs      # 命令输入
│   │   │       ├── handler.rs      # 处理入口
│   │   │       ├── validator.rs    # 输入校验
│   │   │       ├── response.rs     # 响应形状
│   │   │       ├── persistence.rs  # 持久化查询
│   │   │       └── tests.rs        # 单元测试
│   │   └── lib.rs
│   └── tests/
│       ├── features/order.feature  # 验收场景，黑盒测试
│       └── acceptance.rs           # 验收 runner，注入替身
├── ordering-test-support/          # 共享替身
├── billing/
└── billing-test-support/
```

## 命名约定

- 测试替身仅在跨模块共享或真实双实现时独立成 `{module}-test-support/` crate
- 事件契约用 JSON Schema 描述载荷
