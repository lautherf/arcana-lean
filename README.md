# Arcana-Lean

Lean 底座下的魔法世界：一个可校验的源，四种视图。

## 目录

| 路径 | 是什么 |
|---|---|
| `arcana-lean/` | Lean 4 骨架。阶段一：只钉名字与签名，body 一律 `sorry` |
| `arcana-store/` | 术语与契约库。四张表：terms / units / claims / evidence |
| `LICENSE` | MIT |

## 快速验证

```bash
cd arcana-lean && lake build      # 应通过，带一条 sorry 警告
```

## 三条硬规则

术语有唯一定义、每个节有入/出、每条断言有反证条件。详情见 `arcana-store/`。

## 许可

MIT。
