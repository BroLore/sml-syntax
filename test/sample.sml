(* Sample covering SML '97 lexical features. (* nested *) still comment TODO *)
structure Stack :> STACK =
struct
  datatype 'a stack = Empty | Push of 'a * 'a stack
  type ('k, 'v) map = ('k * 'v) list
  exception EmptyStack
  val rec len = fn Empty => 0 | Push (_, s) => 1 + len s
  val x' : int = ~42
  val h = 0xFF + ~0x1A
  val w = 0w255 + 0wxFF
  val r = 3.14 + 1e10 + ~2.5E~3
  fun 'a push (x : 'a) s = Push (x, s)
  fun op ++ (a, b) = a @ b
  val s = "tab\t quote\" back\\ ctrl\^A dec\065 uni\u00e9 bad\q"
  val gap = "one \
            \two"
  val c = #"a" :: #"\"" :: #"\\" :: []
  val first = #1 (1, 2) andalso #name {name = true}
  val SOME y = Int.fromString "3"
  val z :: zs = [1, 2]
  val _ = List.map (fn n => n div 2) [] o print
  fun f x = if x then "(* not a comment *)" else raise Fail "no"
end
