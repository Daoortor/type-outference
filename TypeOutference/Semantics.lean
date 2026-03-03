import TypeOutference.AST

inductive Value : Expr → Prop where
  | inst : Value (.inst _ _)

def subst (x : String) (s : Expr) : Expr → Expr
  | .var x' => if (x == x') then s else .var x'
  | .methodCall body m x' arg =>
    .methodCall (subst x s body) m x' (if (x == x') then arg else (subst x s arg))
  | .inst I b => .inst I (b.map $ fun ⟨m, ⟨x', body⟩⟩ => ⟨m, sorry⟩)

inductive SmallStep : Expr → Expr → Prop where
  | callerCong : SmallStep e e' → SmallStep (.methodCall e m x e'') (.methodCall e' m x e'')
  | implLookup : b.lookup m = some ⟨x', body⟩ → SmallStep (.methodCall (.inst I b) m x e) (subst x e body)
