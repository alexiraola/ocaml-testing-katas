let numbers text = String.split_all ~sep:"," text

let calculate text = 
  if text="" then 0
  else numbers text
    |> List.map int_of_string
    |> List.fold_left (+) 0
