let check_int = Alcotest.(check int)

let case name input expected =
  Alcotest.test_case name `Quick (fun () ->
      check_int name expected (String_calculator.calculate input))

let () =
  Alcotest.run "String calculator"
    [
      ( "calculate",
        [
          case "empty or null returns 0" "" 0;
          case "String with one number returns the number" "1" 1;
        ] );
      ( "sum",
        [
          case "Numbers separated by comma are summed" "1,2,3" 6;
          case "Numbers separated by comma are summed" "1,2" 3;
        ] );
      ( "ignores non numeric",
        [
          case "Non numeric example 1" "a" 0;
          case "Non numeric example 2" "1,a" 1;
          case "Non numeric example 3" "1,a,2" 3;
          case "Non numeric example 3" "1a,2" 2;
        ] );
      ( "custom separator",
        [
          case "Accepts custom separator" "//#/3#2" 5;
        ] );
    ]
