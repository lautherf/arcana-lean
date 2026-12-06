/-!
# Arcana · 基础定义

阶段一纪律：**只钉名字与签名，body 一律 sorry。**

本文件回答的问题只有一个：这个世界有哪些东西？
至于它们怎么动，见 `Cast.lean`（契约）与 `Runtime.lean`（执行）。
-/

namespace Arcana

/-- 位置，单位毫米。
    用整数而非浮点：阶段一不让浮点语义参与任何判定。 -/
structure Vec2 where
  x : Nat
  y : Nat
  deriving Repr, DecidableEq

/-- 四元素。标签，不是连续量。 -/
inductive Element where
  | fire
  | water
  | earth
  | air
  deriving Repr, DecidableEq

/-- 魔力账面：可读、可算、可比较。
    **不代表可以花。** 花的是 `ManaToken`。 -/
structure Mana where
  amount : Nat
  deriving Repr, DecidableEq

/-- 魔力凭证：一次性、不可复制、不可借支。

    ⚠ Lean 不是线性类型系统。这里的“不可复制”是**约定**，不是类型强制：
    构造函数设为 private 只能阻止外部凭空造币，阻止不了持有者复制一份。
    真正的线性约束，要靠审计或等内核支持——这句话本身就是“世界 Lean 与 Lean 的差”。 -/
structure ManaToken where
  private mk ::
  charge : Nat
  deriving Repr

/-- 施法者。 -/
structure Caster where
  name  : String
  pos   : Vec2
  mana  : Mana
  focus : Float
  deriving Repr

/-- 目标。 -/
structure Target where
  pos : Vec2
  deriving Repr

/-- 咒语：以元素为参数，故火球与冰锥共用同一骨架。 -/
structure Spell (e : Element) where
  cost    : Nat
  rangeMm : Nat
  deriving Repr

/-- 曼哈顿距离，单位毫米。不开方，避免引入浮点。 -/
def distMm (a b : Vec2) : Nat :=
  let dx := if a.x ≥ b.x then a.x - b.x else b.x - a.x
  let dy := if a.y ≥ b.y then a.y - b.y else b.y - a.y
  dx + dy

/-- 视线判定。阶段一恒为 true，阶段二再接遮挡物。 -/
def sightOK (_ _ : Vec2) : Bool := true

/-- 造币：唯一的发放入口。 -/
def mint (n : Nat) : ManaToken := ManaToken.mk n

/-- 花掉。约定上只能调用一次；类型系统不会阻止第二次。 -/
def consume (_ : ManaToken) : Unit := ()

end Arcana
