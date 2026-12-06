import Arcana.Cast

/-!
# Arcana · 执行层（世界运行时）

这一层回答的是另一件事：**一次施法按什么顺序被拒。**
契约层保证“不成立的咒不存在”，执行层负责说清“它为什么不成”。
两者分工不能混：执行层可以解释，但不能代替内核判决。
-/

namespace Arcana

/-- 三种拒绝理由，与三条誓约一一对应。 -/
inductive CastError where
  | notEnoughMana
  | outOfRange
  | noLineOfSight
  deriving Repr, DecidableEq

/-- 世界的执行器：先验三条，再扣，再放。

    注意顺序——先验后扣，正是“先偿律”的反面写法：
    契约不成立时不该扣魔力，只有成立才扣。 -/
def cast? (c : Caster) (s : Spell e) (t : Target) : Except CastError CastResult :=
  if c.mana.amount ≥ s.cost then
    if distMm c.pos t.pos ≤ s.rangeMm then
      if sightOK c.pos t.pos then
        .ok { remaining := c.mana.amount - s.cost, effect := "现象发生" }
      else .error .noLineOfSight
    else .error .outOfRange
  else .error .notEnoughMana

end Arcana
