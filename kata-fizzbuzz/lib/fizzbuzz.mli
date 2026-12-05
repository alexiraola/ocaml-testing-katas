(** Punto de entrada de la kata FizzBuzz. *)

val value : int -> string
(** [value n] devuelve ["Fizz"], ["Buzz"], ["FizzBuzz"] o la representacion
    decimal de [n], segun la clasificacion clasica de FizzBuzz. Esta pensada
    para [n >= 1]. *)

val sequence : ?start:int -> ?stop:int -> unit -> string list
(** [sequence ~start ~stop ()] devuelve la lista de [value] para cada entero
    desde [start] (incluido) hasta [stop] (incluido).

    Por defecto [start = 1] y [stop = 100]. Si [start > stop], devuelve []. *)

val run : ?start:int -> ?stop:int -> unit -> unit
(** [run ~start ~stop ()] imprime el resultado de [sequence ~start ~stop ()],
    un valor por linea. *)
