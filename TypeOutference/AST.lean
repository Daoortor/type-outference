import Std.Data.HashMap

abbrev TypeVar := String
abbrev InterfaceName := String

abbrev Variance := Bool
abbrev KindCtx := Std.HashMap String Bool
abbrev MethodName := String

namespace User
inductive Typ : Type
  | var : TypeVar → Typ
  | any : Typ
  | interface : InterfaceName → List Typ → Typ
end User

structure MethodSig (T : Type) where
  argType : T
  outType : T

abbrev BodySig (T : Type) := Std.HashMap MethodName (MethodSig T)
abbrev Hierarchy (T : Type) := Std.HashMap InterfaceName (KindCtx × BodySig T)

inductive Expr
  | var : String → Expr
  | methodCall : Expr → MethodName → String → Expr → Expr
  | inst : InterfaceName → List (MethodName × (String × Expr)) → Expr

structure Program (T : Type) where
  hierarchy : Hierarchy T
  expr : Expr
  type : T
