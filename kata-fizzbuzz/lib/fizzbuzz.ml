type numberType = 
  | Number of int
  | Fizz
  | Buzz
  | FizzBuzz

let classify n =
  if n mod 15 = 0 then FizzBuzz
  else if n mod 3 = 0 then Fizz
  else if n mod 5 = 0 then Buzz
  else Number n

let to_string = function
  | Number n -> string_of_int n
  | Fizz -> "Fizz"
  | Buzz -> "Buzz"
  | FizzBuzz -> "FizzBuzz"

let value n = to_string (classify n)

let sequence ?(start = 1) ?(stop = 100) () =
  if start > stop then []
  else List.init (stop - start + 1) (fun i -> value (start + i))

(* El CLI ya esta cableado: imprime la secuencia, un valor por linea. *)
let run ?start ?stop () = sequence ?start ?stop () |> List.iter print_endline
