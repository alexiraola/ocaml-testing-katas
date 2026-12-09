let convert s = 
  let separators = [" "; "-"; "_"] in
  let normalize_separators text = List.fold_left
    (fun acc sep -> String.replace_all ~sub:sep ~by:"-" acc) 
    s 
    separators in
  let split_words text = String.split_all ~sep:"-" text in
  let words = split_words (normalize_separators s) in
  let capitalize word = String.mapi (fun i c -> if i = 0 then Char.uppercase_ascii c else c) word in 

  let camelcase_words = List.map 
    (fun word -> capitalize word)
    words in

  String.concat "" camelcase_words
