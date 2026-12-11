let prefix_size = 4

let separator_from text =
  if String.starts_with ~prefix:"//" text then
    ( String.sub text prefix_size (String.length text - prefix_size),
      String.sub text 2 1 )
  else (text, ",")

let get_numbers (text, sep) = String.split_all ~sep text

let calculate text =
  separator_from text |> get_numbers
  |> List.filter_map int_of_string_opt
  |> List.fold_left ( + ) 0
