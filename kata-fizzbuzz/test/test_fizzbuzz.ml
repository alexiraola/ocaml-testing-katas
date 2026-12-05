(* Tests de la kata FizzBuzz.

   Se ejecutan con:
     dune test

   Al principio fallaran: son la especificacion (TDD). Implementa una funcion,
   vuelve a ejecutar y pasa al siguiente test. *)

let check_string = Alcotest.(check string)
let check_strings = Alcotest.(check (list string))

(* Un caso de test por numero, para que Alcotest muestre todos los fallos. *)
let value_case (n, expected) =
  Alcotest.test_case
    (Printf.sprintf "%d -> %s" n expected)
    `Quick
    (fun () -> check_string "value" expected (Fizzbuzz.value n))

let value_cases =
  [
    (1, "1");
    (2, "2");
    (3, "Fizz");
    (4, "4");
    (5, "Buzz");
    (6, "Fizz");
    (7, "7");
    (10, "Buzz");
    (15, "FizzBuzz");
    (30, "FizzBuzz");
  ]

let test_sequence_default_longitud () =
  Alcotest.(check int) "1..100 tiene 100 elementos" 100
    (List.length (Fizzbuzz.sequence ()))

let test_sequence_default_empieza () =
  check_string "empieza en 1" "1" (List.hd (Fizzbuzz.sequence ()))

let test_sequence_default_termina () =
  let ultimo = List.hd (List.rev (Fizzbuzz.sequence ())) in
  check_string "termina en Buzz" "Buzz" ultimo

let test_sequence_rango () =
  check_strings "14..16" [ "14"; "FizzBuzz"; "16" ]
    (Fizzbuzz.sequence ~start:14 ~stop:16 ())

let test_sequence_un_elemento () =
  check_strings "un solo elemento" [ "FizzBuzz" ]
    (Fizzbuzz.sequence ~start:15 ~stop:15 ())

let test_sequence_rango_vacio () =
  check_strings "start > stop" []
    (Fizzbuzz.sequence ~start:3 ~stop:2 ())

let () =
  Alcotest.run "FizzBuzz"
    [
      ("Fizzbuzz.value", List.map value_case value_cases);
      ( "Fizzbuzz.sequence",
        [
          Alcotest.test_case "por defecto: longitud" `Quick
            test_sequence_default_longitud;
          Alcotest.test_case "por defecto: empieza en 1" `Quick
            test_sequence_default_empieza;
          Alcotest.test_case "por defecto: termina en Buzz" `Quick
            test_sequence_default_termina;
          Alcotest.test_case "rango 14..16" `Quick test_sequence_rango;
          Alcotest.test_case "un solo elemento" `Quick
            test_sequence_un_elemento;
          Alcotest.test_case "rango vacio" `Quick test_sequence_rango_vacio;
        ] );
    ]
