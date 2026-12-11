let check_int = Alcotest.(check int)

let case name input expected =
  Alcotest.test_case name `Quick (fun () ->
      check_int name expected (Kata_fibonacci.fib input))

let () =
  Alcotest.run "Fibonacci"
    [
      ( "fib",
        [
          case "0 returns 0" 0 0;
          case "1 returns 1" 1 1;
          case "2 returns 1" 2 1;
          case "3 returns 2" 3 2;
          case "4 returns 3" 4 3;
          case "6 returns 8" 6 8;
        ] );
    ]
