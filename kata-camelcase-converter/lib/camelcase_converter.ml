let replace_separator text sep = String.replace_all ~sub:sep ~by:"-" text

let normalize_separators text = List.fold_left
  replace_separator
  text 
  [" "; "-"; "_"]

let split_words text = String.split_all ~sep:"-" text

let capitalize word = 
  String.mapi 
    (fun i c -> if i = 0 then Char.uppercase_ascii c else c) 
  word

let convert s = normalize_separators s 
  |> split_words
  |> List.map capitalize
  |> String.concat ""
