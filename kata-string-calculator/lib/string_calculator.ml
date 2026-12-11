let prefix_size = 4
let separator text = 
  if String.starts_with ~prefix:"//" text 
  then (String.sub text prefix_size (String.length text - prefix_size), String.sub text 2 1)
  else (text, ",")
let numbers (text, sep) = String.split_all ~sep:sep text

let calculate text = separator text
    |> numbers
    |> List.filter_map int_of_string_opt
    |> List.fold_left (+) 0
