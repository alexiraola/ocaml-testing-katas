let usage =
  "Uso: fizzbuzz [N]\n\
  \n\
   Sin argumentos imprime la secuencia del 1 al 100.\n\
   Con N imprime el valor de FizzBuzz para N.\n"

let () =
  match Array.to_list Sys.argv with
  | [ _ ] -> Fizzbuzz.run ()
  | [ _; arg ] -> (
      match int_of_string_opt arg with
      | Some n -> print_endline (Fizzbuzz.value n)
      | None ->
          Printf.eprintf "Argumento invalido: %s\n\n%s" arg usage;
          exit 2)
  | _ ->
      Printf.eprintf "%s" usage;
      exit 2
