# kilohinta (OCaml)

Finnish coffee price-per-kilo helper by Kahvi Tarjous — compare grocery and coffee offers by price per kilo (kilohinta, EUR/kg).

Pack sizes differ (450 g vs 500 g coffee bags are the classic Finnish
example), so the shelf price alone does not tell you which offer is cheaper.
This small library computes price per kilo (`price * 1000 / grams`),
validates its inputs, ranks offers cheapest first, and formats EUR/kg the
Finnish way (decimal comma).

```ocaml
let () =
  [ { Kilohinta.name = "Coffee A"; price = 6.00; grams = 500. };
    { Kilohinta.name = "Coffee B"; price = 5.49; grams = 450. };
    { Kilohinta.name = "Coffee C"; price = 11.00; grams = 1000. } ]
  |> Kilohinta.rank_offers
  |> List.iter (fun r ->
         Printf.printf "%s: %s\n" r.Kilohinta.offer.name
           (Kilohinta.format_eur_per_kilo r.Kilohinta.price_per_kilo))
(* Coffee C: 11,00 €/kg
   Coffee A: 12,00 €/kg
   Coffee B: 12,20 €/kg *)
```

API: `Kilohinta.price_per_kilo price grams` (alias `pricePerKilo`),
`rank_offers`, `cheapest_offer`, `format_eur_per_kilo`. Invalid input
(negative price, non-positive or non-finite grams) raises
`Invalid_argument`.

Build/test: prepared for opam as `kilohinta` 1.0.0 (dune project);
locally `dune runtest`.

Live calculator and background (Finnish): [Kahvi Tarjous kilohinta](https://kahvitarjous.com/kahvin-kilohinta/)

Version 1.0.0. Maintainer: Kahvi Tarjous <support@kahvitarjous.com>.
MIT license (see LICENSE).
