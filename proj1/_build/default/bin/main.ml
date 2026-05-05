open Proj1.Types
open Proj1.Logic

let y = color_to_string Yellow
let r = string_to_color "Red"

let () = 
  print_endline y;
  print_endline (match r with Some c -> color_to_string c | None -> "None")