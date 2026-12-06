import Arcana.Runtime

/-!
# Arcana · 阶段一验收

判据只有两条：
1. `lake build` 能过（带 sorry 警告）；
2. 同一个 `cast` 在三种情况下各报一次**不同**的错。
-/

namespace Arcana

def caster (m : Nat) (p : Vec2) : Caster :=
  { name := "学徒", pos := p, mana := { amount := m }, focus := 1.0 }

def target (p : Vec2) : Target := { pos := p }

/-- 火球术：三十点魔力，三米射程。 -/
def fireball : Spell Element.fire := { cost := 30, rangeMm := 3000 }

-- ① 通过：魔力足、在射程内、视线通
#eval cast? (caster 50 ⟨0, 0⟩) fireball (target ⟨1500, 0⟩)

-- ② 拒绝：魔力不足
#eval cast? (caster 10 ⟨0, 0⟩) fireball (target ⟨1500, 0⟩)

-- ③ 拒绝：超出射程
#eval cast? (caster 50 ⟨0, 0⟩) fireball (target ⟨9000, 0⟩)

-- ④ 缺一条誓约时，签名并未闭合：返回值仍是一串箭头，不是结果
#check cast (caster 50 ⟨0, 0⟩) fireball (target ⟨1500, 0⟩)

-- ⑤ 第三种拒绝（noLineOfSight）在阶段一不可达：sightOK 恒为 true。
--    阶段二接入遮挡物后才会出现，此处只留证据，不造假。

end Arcana
