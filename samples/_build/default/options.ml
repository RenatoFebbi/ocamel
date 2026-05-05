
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



let a b c = 
      match z with
      | 1 -> "one"
      | 2 -> "two" 

  (*is equal too=*) 