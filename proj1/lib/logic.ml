open Types

let color_to_string cs =

    match cs with
    | Red -> "Red"
    | Green -> "Green"
    | Blue -> "Blue"
    | Yellow -> "Yellow"
    | Purple -> "Purple"
    | Orange -> "Orange"

let string_to_color clr  =

    match clr with
    | "Red" -> Some Red
    | "Green" -> Some Green
    | "Blue" -> Some Blue
    | "Yellow"-> Some Yellow
    | "Purple" -> Some Purple
    | "Orange" -> Some Orange
    | _ -> None 




    