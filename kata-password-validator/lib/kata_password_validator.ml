let has_min_length password = String.length password >= 6

let contains_digits password =
  String.exists (fun c -> c >= '0' && c <= '9') password

let contains_lowercase password =
  String.exists (fun c -> c >= 'a' && c <= 'z') password

let contains_uppercase password =
  String.exists (fun c -> c >= 'A' && c <= 'Z') password

let contains_special password =
  String.exists
    (fun c ->
      not
        ((c >= 'a' && c <= 'z')
        || (c >= 'A' && c <= 'Z')
        || (c >= '0' && c <= '9')))
    password

let validate password =
  has_min_length password && contains_digits password
  && contains_lowercase password
  && contains_uppercase password
  && contains_special password
