# Kata FizzBuzz en OCaml

Proyecto de la kata FizzBuzz en OCaml. Incluye una solución basada en un tipo
algebraico, CLI y tests unitarios con Alcotest.

## Requisitos

- OCaml >= 4.14 (probado con 5.5)
- Dune >= 3.8
- Alcotest (solo para los tests)

## Puesta en marcha

```sh
# Instala las dependencias del proyecto (incluidas las de test)
opam install . --deps-only --with-test

# Compila
dune build

# Ejecuta los tests
dune test

# Prueba el CLI
dune exec fizzbuzz -- 15
dune exec fizzbuzz            # secuencia 1..100
```

## Estructura

```
.
├── dune-project        # configuracion del proyecto y dependencias
├── fizzbuzz.opam       # generado por dune a partir de dune-project
├── bin/
│   ├── dune
│   └── main.ml         # CLI: lee argumentos y llama a Fizzbuzz
├── lib/
│   ├── dune
│   ├── fizzbuzz.mli    # interfaz documentada
│   └── fizzbuzz.ml     # clasificacion, value, sequence y run
└── test/
    ├── dune
    └── test_fizzbuzz.ml
```

## Implementacion

La solución modela los cuatro resultados posibles con un tipo variante:

```ocaml
type numberType =
  | Number of int
  | Fizz
  | Buzz
  | FizzBuzz
```

- `classify : int -> numberType` decide qué caso corresponde.
- `to_string : numberType -> string` convierte el caso a texto.
- `value n = to_string (classify n)`.
- `sequence ~start ~stop ()` genera el rango inclusivo con `List.init`.
- `run ~start ~stop ()` imprime la secuencia.

Los tests cubren los cuatro casos de `value` y varios rangos de `sequence`.

## Especificacion

| Entrada | Salida      |
|---------|-------------|
| 1       | `"1"`       |
| 3       | `"Fizz"`    |
| 5       | `"Buzz"`    |
| 15      | `"FizzBuzz"`|
| 7       | `"7"`       |

`sequence ~start ~stop ()` devuelve la lista de valores desde `start` hasta
`stop`, ambos incluidos. Si `start > stop`, devuelve `[]`.

## Sobre el diseno

El tipo variante hace explícitos los cuatro resultados y permite que
`to_string` sea exhaustivo: el compilador obliga a cubrir todos los casos.

La alternativa más composable sería representar las reglas como datos
(`{ divisor; word }`) y concatenar las palabras que casan. Eso evita el caso
especial de 15 y permite añadir nuevas reglas sin tocar `value`, a costa de un
poco más de maquinaria. Para esta kata, el tipo variante es suficiente.

## Comandos utiles

```sh
dune build          # compilar todo
dune test           # ejecutar los tests
dune exec fizzbuzz  # ejecutar el CLI
dune utop lib       # REPL con la biblioteca cargada
dune clean          # limpiar _build
```
