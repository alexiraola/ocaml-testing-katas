let check_int = Alcotest.(check bool)

let case name input expected =
  Alcotest.test_case name `Quick (fun () ->
      check_int name expected (Kata_password_validator.validate input))

let () =
  Alcotest.run "Password validator"
    [
      ( "validate",
        [
          case "Valid password returns true" "1234abcdABCD_" true;
          case "short password returns false" "1aA_" false;
          case "password without digit returns false" "abcdABCD_" false;
          case "password without lowercase returns false" "1234ABCD_" false;
          case "password without uppercase returns false" "1234abcd_" false;
          case "password without special chars returns false" "1234abcdABCD"
            false;
        ] );
    ]
