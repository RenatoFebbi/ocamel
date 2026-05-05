

type color = Red | Green | Blue    (* each option is a "constructor" , always Capital letter *)

let c : color = Red


(* variants can carry data too *)

type shape =
  | Circle of float               (* Circle holds one float  (radius) *)
  | Rectangle of float * float    (* Rectangle holds two floats (w, h) *)

let s = Circle 3.14
let r = Rectangle (4.0, 5.0)


(* to use a variant you pattern match on it *)

let area (sh : shape) : float =
  match sh with
  | Circle radius -> Float.pi *. radius *. radius
  | Rectangle (w, h) -> w *. h


let a = area s    (* Circle 3.14  ->  ~31.17 *)
let b = area r    (* Rectangle    ->  20.0   *)


(* real example : a type that is either an error or a value *)
(* similar to option but you can attach a message to the failure *)

type 'a result =
  | Ok of 'a
  | Err of string

let safe_div (x : int) (y : int) : int result =
  if y = 0 then Err "division by zero"   (* cant divide -> wrap in Err *)
  else Ok (x / y)                         (* success     -> wrap in Ok  *)

let r1 = safe_div 10 2    (* Ok 5               *)
let r2 = safe_div 10 0    (* Err "division by zero" *)