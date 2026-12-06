import Arcana.Basic

/-!
# Arcana · 契约层（内核保证的东西）

这一层只回答一件事：**什么样的施法“存在”。**
三条誓约以参数身份进入签名，任意一条缺席，项就构造不出来——这就是“咒不成”。
本层 body 仍是 sorry，噪声为零。
-/

namespace Arcana

/-- 施法结果：剩余魔力 + 现象描述。 -/
structure CastResult where
  remaining : Nat
  effect    : String
  deriving Repr

/-- 施法契约。

    `hMana` 魔力够 · `hRange` 在射程内 · `hSight` 视线通。
    这三条不是注释，是**参数**：少给一条，返回值就还是函数，不是结果。 -/
def cast (c : Caster) (s : Spell e) (t : Target)
    (hMana  : c.mana.amount ≥ s.cost)
    (hRange : distMm c.pos t.pos ≤ s.rangeMm)
    (hSight : sightOK c.pos t.pos = true) : CastResult :=
  sorry

end Arcana
