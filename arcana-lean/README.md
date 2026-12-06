# Arcana · Lean 骨架（阶段一）

## 这一版是什么

只钉**名字与签名**，body 一律 `sorry`。目的是先证明一件事：
三条誓约能不能以参数身份立住，以及不成立时能不能各自报出不同的错。

## 三层分工

| 文件 | 层 | 回答什么 | 谁保证 |
|---|---|---|---|
| `Arcana/Basic.lean` | 基础 | 世界有哪些东西 | 命名 |
| `Arcana/Cast.lean` | 契约 | 什么样的施法"存在" | 内核 |
| `Arcana/Runtime.lean` | 执行 | 一次施法按什么顺序被拒 | 运行时 |
| `Arcana/Demo.lean` | 验收 | 三种拒绝各报一次 | 可观测 |

## 能保证的，和只是约定的

| 项 | 状态 |
|---|---|
| 少给一条誓约就构造不出结果 | **类型强制**（见 `#check` 输出仍是一串箭头） |
| 三条拒绝理由互不混淆 | **运行时可测** |
| 魔力一次性、不可复制 | **只是约定**——Lean 不是线性类型系统，构造函数 private 只挡住外部造币，挡不住持有者复制 |

最后一行不是缺陷记录，是设定层面的结论：**世界 Lean 与 Lean 的差，就在这里。**

## 命令

```bash
./verify.sh     # 编译 + 跑 Demo，一条命令复核
lake build      # 应通过，带一条 sorry 警告
lake env lean Arcana/Demo.lean   # 直接看 #eval / #check 输出
```

## 阶段二要做的事

1. 把 `cast` 的 sorry 换成真证明（`by simp [distMm, sightOK]` 起手）。
2. `sightOK` 接遮挡物，`noLineOfSight` 才会第一次可达。
3. 凭证扣减进 `cast?`，先偿律才有实现。
