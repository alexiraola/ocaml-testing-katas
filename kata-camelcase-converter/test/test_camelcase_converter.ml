let check_string = Alcotest.(check string)
let check_strings = Alcotest.(check (list string))

let test_whitespace () =
  check_string "whitespace" "" (Camelcase_converter.convert "")

let test_one_word () =
  check_string "One uppercase word" "Foo" (Camelcase_converter.convert "Foo")

let test_two_word () =
  check_string "Two uppercase words" "FooBar" (Camelcase_converter.convert "Foo Bar")

let () =
  Alcotest.run "CamelCase converter"
    [
      ("convert", [
        Alcotest.test_case "whitespace returns whitespace" `Quick test_whitespace;
        Alcotest.test_case "Uppercase words returns same word" `Quick test_one_word;
        Alcotest.test_case "Two Uppercase words separated with whitespace return words without whitespace" `Quick test_two_word;
      ])
    ]
