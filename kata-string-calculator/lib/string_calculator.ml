let numbers text = String.split_all ~sep:"," text

let calculate text = numbers text
    |> List.filter_map int_of_string_opt
    |> List.fold_left (+) 0
