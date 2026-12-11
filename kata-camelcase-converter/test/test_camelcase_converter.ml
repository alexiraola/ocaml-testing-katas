let check_string = Alcotest.(check string)

let case name input expected =
  Alcotest.test_case name `Quick (fun () ->
      check_string name expected (Camelcase_converter.convert input))

let () =
  Alcotest.run "CamelCase converter"
    [
      ( "convert",
        [
          case "whitespace returns whitespace" "" "";
          case "Uppercase words returns same word" "Foo" "Foo";
          case
            "Two Uppercase words separated with whitespace return words without whitespace"
            "Foo Bar" "FooBar";
          case "Separated by - or _" "Foo_Bar-Foo" "FooBarFoo";
          case "Lowercase word converts to uppercase" "foo" "Foo";
          case "For lowercase words with separators, each word is transformed and joined" "foo_bar foo-bar" "FooBarFooBar"
        ] );
    ]
