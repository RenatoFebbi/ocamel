

                  (*   INPUT lst = a' list, list of generics   *)(*   ouput a' option  *)     

 let rec list_max (lst: 'a list) : 'a option = (*optionally return a' or return nothing*)
  match lst with                               
  | [] -> None                                  (*list empty  ->  return NONE *)
  | h :: t -> begin                             (* non empty, time to match ( h : index, (t : rest of list ...))                                                                                                                                                           *)
        match list_max t with                    
        | None -> Some h                        (*returned t is nothing  :  -> return SOME head*)
        | Some m -> Some (max h m)
  end
   

  let d = list_max [1; 6; 3; 4; 2] 





  (* function keyword *) 

let rec length  lst = 
      match lst with
      | [] -> 0
      | _ :: t -> 1 + length t


(* when searching for the specific index function keytwork helps us *)

let rec length  = function 
      | [] -> 0
      | _ :: t -> 1 + length t

