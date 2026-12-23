(** Finnish coffee price-per-kilo helper by Kahvi Tarjous.

    Compare offers by price per kilo (kilohinta, EUR/kg): pack sizes differ
    (450 g vs 500 g coffee bags), so shelf price alone is not comparable. *)

type offer = { name : string; price : float; grams : float }
(** A single offer: name, pack price in EUR, pack weight in grams. *)

type ranked_offer = { offer : offer; price_per_kilo : float }
(** An offer together with its computed price per kilo in EUR/kg. *)

val price_per_kilo : float -> float -> float
(** [price_per_kilo price grams] is [price *. 1000. /. grams].
    Raises [Invalid_argument] on a negative or non-finite price, or on
    non-positive or non-finite grams. *)

val pricePerKilo : float -> float -> float
(** Alias for {!price_per_kilo}. *)

val rank_offers : offer list -> ranked_offer list
(** Rank offers cheapest first by price per kilo; ties break by name. *)

val cheapest_offer : offer list -> ranked_offer option
(** The cheapest offer by price per kilo, if any. *)

val format_eur_per_kilo : float -> string
(** Format an EUR/kg value the Finnish way, e.g. ["12,20 €/kg"]. *)
