let check_string = Alcotest.(check string)
let check_strings = Alcotest.(check (list string))

let test_whitespace () =
  check_string "whitespace" "" (Camelcase_converter.convert "")

let test_one_word () =
  check_string "One uppercase word" "Foo" (Camelcase_converter.convert "Foo")

let test_two_word () =
  check_string "Two uppercase words" "FooBar" (Camelcase_converter.convert "Foo Bar")

let test_separated_by_underscore () =
  check_string "Separated by - or _" "FooBarFoo" (Camelcase_converter.convert "Foo_Bar-Foo")

let () =
  Alcotest.run "CamelCase converter"
    [
      ("convert", [
        Alcotest.test_case "whitespace returns whitespace" `Quick test_whitespace;
        Alcotest.test_case "Uppercase words returns same word" `Quick test_one_word;
        Alcotest.test_case "Two Uppercase words separated with whitespace return words without whitespace" `Quick test_two_word;
        Alcotest.test_case "Separated by - or _" `Quick test_separated_by_underscore;
      ])
    ]
