let convert s = 
  let separators = [" "; "-"; "_"] in
  List.fold_left 
    (fun acc sep -> String.replace_all ~sub:sep ~by:"" acc) 
    s 
    separators
