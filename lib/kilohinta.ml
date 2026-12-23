type offer = { name : string; price : float; grams : float }

type ranked_offer = { offer : offer; price_per_kilo : float }

let price_per_kilo price grams =
  if (not (Float.is_finite price)) || price < 0. then
    invalid_arg "price must be a finite number >= 0";
  if (not (Float.is_finite grams)) || grams <= 0. then
    invalid_arg "grams must be a finite number > 0";
  price *. 1000. /. grams

let pricePerKilo = price_per_kilo

let rank_offers offers =
  offers
  |> List.map (fun offer ->
         { offer; price_per_kilo = price_per_kilo offer.price offer.grams })
  |> List.sort (fun a b ->
         let by_price = Float.compare a.price_per_kilo b.price_per_kilo in
         if by_price <> 0 then by_price
         else String.compare a.offer.name b.offer.name)

let cheapest_offer offers =
  match rank_offers offers with [] -> None | best :: _ -> Some best

let format_eur_per_kilo value =
  if (not (Float.is_finite value)) || value < 0. then
    invalid_arg "value must be a finite number >= 0";
  let text = Printf.sprintf "%.2f" value in
  let text = String.map (fun c -> if c = '.' then ',' else c) text in
  text ^ " €/kg"
