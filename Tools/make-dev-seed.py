#!/usr/bin/env python3
"""Writes Loont/Resources/DevCatalogue/seed.json: a made-up but plausible
development catalogue with the fields of price file format 2. Prices are
sample data (PRD §5: Checkjebon data never ships). Deterministic.

Usage: python3 Tools/make-dev-seed.py > Loont/Resources/DevCatalogue/seed.json
"""
import json, random

random.seed(20261030)

CHAINS = [
    dict(id="ah", name="Albert Heijn", aliases=["Albert Heijn", "Albert Heijn XL", "AH"], sells_online=True,
         shop_url="https://www.ah.nl", search_url="https://www.ah.nl/zoeken?query={q}", online_note="delivery or pick-up", fetched="today",
         house="AH", factor=1.06),
    dict(id="jumbo", name="Jumbo", aliases=["Jumbo", "Jumbo Foodmarkt"], sells_online=True,
         shop_url="https://www.jumbo.com", search_url="https://www.jumbo.com/producten/?searchType=keyword&searchTerms={q}", online_note="delivery or pick-up", fetched="today",
         house="Jumbo", factor=1.00),
    dict(id="dirk", name="Dirk", aliases=["Dirk", "Dirk van den Broek"], sells_online=True,
         shop_url="https://www.dirk.nl", search_url="https://www.dirk.nl/zoeken/producten/{q}", online_note="delivery or pick-up", fetched="today",
         house="1 de Beste", factor=0.92),
    dict(id="plus", name="Plus", aliases=["PLUS", "Plus"], sells_online=True,
         shop_url="https://www.plus.nl", search_url="https://www.plus.nl/zoekresultaten?SearchTerm={q}", online_note="delivery or pick-up", fetched="today",
         house="PLUS", factor=0.99),
    dict(id="aldi", name="Aldi", aliases=["ALDI", "Aldi"], sells_online=False,
         shop_url="https://www.aldi.nl", search_url=None, online_note=None, fetched="today",
         house="Aldi", factor=0.95),
    dict(id="lidl", name="Lidl", aliases=["Lidl"], sells_online=False,
         shop_url="https://www.lidl.nl", search_url=None, online_note=None, fetched="none",
         house="Lidl", factor=0.89),
]

# id, English name, Dutch name, unit, step, default, category, base price cents at Jumbo, size text, grams (for unit price) , brand, search words
G = []
def g(id, name, nl, unit, step, default, cat, base, size=None, grams=None, brand=None, search=""):
    G.append(dict(id=id, name=name, hint=nl, unit=unit, step_milli=step, default_milli=default, category=cat, base=base, size=size, grams=grams, brand=brand, search=search))

g("milk-semi-1l", "Semi-skimmed milk 1 L", "Halfvolle melk", "×", 1000, 1000, "Dairy", 119, "1 L", 1000, search="melk milk")
g("bananas-kg", "Bananas", "Bananen", "kg", 500, 1000, "Fruit", 189, "per kg", 1000, search="banaan")
g("peanut-butter-350g", "Peanut butter 350 g", "Pindakaas", "×", 1000, 1000, "Spreads", 319, "350 g", 350, brand="Calvé", search="calve pindakaas")
g("eggs-10", "Eggs, 10", "Eieren 10 st", "×", 1000, 1000, "Dairy", 289, "10 stuks", search="ei eieren")
g("chicken-breast-kg", "Chicken breast 1 kg", "Kipfilet", "×", 1000, 1000, "Meat", 999, "1 kg", 1000, search="kip chicken")
g("wholemeal-bread", "Wholemeal bread", "Brood volkoren", "×", 1000, 1000, "Bakery", 199, "800 g", 800, search="brood bread volkoren")
g("butter-250g", "Butter 250 g", "Roomboter", "×", 1000, 1000, "Dairy", 249, "250 g", 250, search="boter")
g("gouda-young-500g", "Young Gouda 500 g", "Jonge kaas", "×", 1000, 1000, "Dairy", 599, "500 g", 500, search="kaas cheese gouda")
g("yoghurt-1l", "Plain yoghurt 1 L", "Volle yoghurt", "×", 1000, 1000, "Dairy", 149, "1 L", 1000, search="yoghurt")
g("apples-kg", "Apples", "Appels", "kg", 500, 1000, "Fruit", 249, "per kg", 1000, search="appel elstar")
g("potatoes-2kg", "Potatoes 2 kg", "Aardappelen kruimig", "×", 1000, 1000, "Vegetables", 279, "2 kg", 2000, search="aardappel")
g("onions-1kg", "Onions 1 kg", "Uien", "×", 1000, 1000, "Vegetables", 129, "1 kg", 1000, search="ui onion")
g("tomatoes-500g", "Tomatoes 500 g", "Trostomaten", "×", 1000, 1000, "Vegetables", 199, "500 g", 500, search="tomaat")
g("cucumber", "Cucumber", "Komkommer", "×", 1000, 1000, "Vegetables", 89, "1 stuk", search="komkommer")
g("peppers-3", "Peppers, 3", "Paprika mix 3 st", "×", 1000, 1000, "Vegetables", 249, "3 stuks", search="paprika pepper")
g("spinach-450g", "Spinach 450 g", "Spinazie", "×", 1000, 1000, "Vegetables", 169, "450 g", 450, search="spinazie")
g("rice-1kg", "Rice 1 kg", "Rijst zilvervlies", "×", 1000, 1000, "Dry goods", 219, "1 kg", 1000, search="rijst rice")
g("pasta-500g", "Spaghetti 500 g", "Spaghetti", "×", 1000, 1000, "Dry goods", 99, "500 g", 500, search="pasta spaghetti")
g("olive-oil-750ml", "Olive oil 750 ml", "Olijfolie extra vierge", "×", 1000, 1000, "Dry goods", 749, "750 ml", 750, search="olie oil olijf")
g("sunflower-oil-1l", "Sunflower oil 1 L", "Zonnebloemolie", "×", 1000, 1000, "Dry goods", 299, "1 L", 1000, search="olie zonnebloem")
g("coffee-500g", "Ground coffee 500 g", "Koffie snelfilter", "×", 1000, 1000, "Drinks", 699, "500 g", 500, brand="Douwe Egberts", search="koffie coffee douwe egberts")
g("tea-40", "Tea, 40 bags", "Thee 40 zakjes", "×", 1000, 1000, "Drinks", 229, "40 zakjes", brand="Pickwick", search="thee tea pickwick")
g("orange-juice-1l", "Orange juice 1 L", "Sinaasappelsap", "×", 1000, 1000, "Drinks", 219, "1 L", 1000, search="sap juice sinaasappel jus")
g("cola-1.5l", "Cola 1.5 L", "Cola", "×", 1000, 1000, "Drinks", 229, "1,5 L", 1500, brand="Coca-Cola", search="cola coca")
g("oats-500g", "Oats 500 g", "Havermout", "×", 1000, 1000, "Breakfast", 109, "500 g", 500, search="haver oats")
g("muesli-750g", "Muesli 750 g", "Krokante muesli", "×", 1000, 1000, "Breakfast", 289, "750 g", 750, search="muesli")
g("hagelslag-400g", "Chocolate sprinkles 400 g", "Hagelslag melk", "×", 1000, 1000, "Breakfast", 299, "400 g", 400, brand="De Ruijter", search="hagelslag ruijter")
g("flour-1kg", "Flour 1 kg", "Tarwebloem", "×", 1000, 1000, "Baking", 99, "1 kg", 1000, search="bloem flour meel")
g("sugar-1kg", "Sugar 1 kg", "Kristalsuiker", "×", 1000, 1000, "Baking", 139, "1 kg", 1000, search="suiker sugar")
g("tuna-145g", "Tuna in water 145 g", "Tonijn in water", "×", 1000, 1000, "Tins", 189, "145 g", 145, search="tonijn tuna")
g("kidney-beans-400g", "Kidney beans 400 g", "Kidneybonen", "×", 1000, 1000, "Tins", 89, "400 g", 400, search="bonen beans")
g("passata-700g", "Passata 700 g", "Passata", "×", 1000, 1000, "Tins", 119, "700 g", 700, search="tomatensaus passata")
g("minced-beef-500g", "Minced beef 500 g", "Rundergehakt", "×", 1000, 1000, "Meat", 549, "500 g", 500, search="gehakt mince")
g("salmon-250g", "Salmon fillet 250 g", "Zalmfilet", "×", 1000, 1000, "Fish", 649, "250 g", 250, search="zalm salmon")
g("ham-150g", "Ham 150 g", "Achterham", "×", 1000, 1000, "Meat", 279, "150 g", 150, search="ham vleeswaren")
g("frozen-peas-750g", "Frozen peas 750 g", "Doperwten diepvries", "×", 1000, 1000, "Frozen", 179, "750 g", 750, search="erwten peas diepvries")
g("pizza-margherita", "Pizza margherita", "Pizza margherita", "×", 1000, 1000, "Frozen", 249, "1 stuk", brand="Dr. Oetker", search="pizza oetker")
g("ice-cream-1l", "Vanilla ice cream 1 L", "Vanille-ijs", "×", 1000, 1000, "Frozen", 349, "1 L", 1000, search="ijs ice cream")
g("crisps-200g", "Crisps 200 g", "Chips naturel", "×", 1000, 1000, "Snacks", 199, "200 g", 200, brand="Lay's", search="chips crisps lays")
g("chocolate-180g", "Milk chocolate 180 g", "Chocolade melk", "×", 1000, 1000, "Snacks", 229, "180 g", 180, brand="Tony's Chocolonely", search="chocolade tony")
g("toilet-paper-12", "Toilet paper, 12 rolls", "Toiletpapier 12 rollen", "×", 1000, 1000, "Household", 599, "12 rollen", search="wc papier toilet")
g("dish-soap-500ml", "Washing-up liquid 500 ml", "Afwasmiddel", "×", 1000, 1000, "Household", 189, "500 ml", 500, brand="Dreft", search="afwas dreft")
g("laundry-detergent", "Laundry detergent, 40 washes", "Wasmiddel 40 wasbeurten", "×", 1000, 1000, "Household", 899, "40 wasbeurten", brand="Ariel", search="wasmiddel ariel laundry")
g("lemons-3", "Lemons, 3", "Citroenen 3 st", "×", 1000, 1000, "Fruit", 149, "3 stuks", search="citroen lemon")
g("garlic", "Garlic", "Knoflook", "×", 1000, 1000, "Vegetables", 79, "1 bol", search="knoflook garlic")
# Specialty range: carried by one or two chains only, so a list of these has too few comparable items at most usual stores.
g("oat-drink-barista-1l", "Oat drink barista 1 L", "Haverdrink barista", "×", 1000, 1000, "Specialty", 249, "1 L", 1000, brand="Oatly", search="oatly haver oat")
g("kombucha-330ml", "Kombucha 330 ml", "Kombucha", "×", 1000, 1000, "Specialty", 279, "330 ml", 330, search="kombucha")
g("tortilla-chips-200g", "Tortilla chips 200 g", "Tortillachips", "×", 1000, 1000, "Specialty", 189, "200 g", 200, brand="Doritos", search="tortilla doritos nachos")
g("guacamole-150g", "Guacamole 150 g", "Guacamole", "×", 1000, 1000, "Specialty", 299, "150 g", 150, search="guacamole avocado dip")
g("halloumi-225g", "Halloumi 225 g", "Halloumi", "×", 1000, 1000, "Specialty", 349, "225 g", 225, search="halloumi grillkaas")
g("mochi-6", "Mochi ice cream, 6", "Mochi-ijs 6 st", "×", 1000, 1000, "Specialty", 449, "6 stuks", search="mochi ijs")
g("prosecco-750ml", "Prosecco 750 ml", "Prosecco", "×", 1000, 1000, "Specialty", 699, "750 ml", 750, search="prosecco bubbels")

def euro(c): return "€ %d.%02d" % (c // 100, c % 100)

def size_unit(grams, size):
    """The base unit the pipeline reduces a size to; the seed's "grams" are millilitres for drinks."""
    if not grams: return None
    return "millilitre" if "L" in (size or "") or "ml" in (size or "") else "gram"

def unit_price_cents(cents, grams):
    """Per 100 g or per 100 ml, rounded half up, as the pipeline writes unit_price_cents."""
    if not grams: return None
    return int(cents * 100 / grams + 0.5)

# Stories the wireframes tell, kept exactly.
FIXED = {
    ("jumbo", "milk-semi-1l"): 119, ("dirk", "milk-semi-1l"): 105, ("ah", "milk-semi-1l"): 125, ("aldi", "milk-semi-1l"): 99, ("plus", "milk-semi-1l"): 115,
    ("jumbo", "bananas-kg"): 189, ("dirk", "bananas-kg"): 169, ("ah", "bananas-kg"): 199, ("aldi", "bananas-kg"): 159, ("plus", "bananas-kg"): 179,
    ("jumbo", "peanut-butter-350g"): 319, ("dirk", "peanut-butter-350g"): 289, ("ah", "peanut-butter-350g"): 329, ("aldi", "peanut-butter-350g"): 199,
}
SPECIALTY_AT = {"oat-drink-barista-1l": {"ah", "plus"}, "kombucha-330ml": {"ah"}, "tortilla-chips-200g": {"ah", "dirk"}, "guacamole-150g": {"ah"},
                "halloumi-225g": {"ah", "plus"}, "mochi-6": {"ah"}, "prosecco-750ml": {"ah", "dirk"}}
MISSING = {("plus", "peanut-butter-350g"), ("dirk", "chicken-breast-kg"), ("aldi", "chicken-breast-kg"), ("aldi", "ham-150g"), ("aldi", "gouda-young-500g"), ("aldi", "orange-juice-1l"), ("plus", "minced-beef-500g"), ("aldi", "coffee-500g"), ("aldi", "cola-1.5l"), ("aldi", "hagelslag-400g"),
           ("aldi", "laundry-detergent"), ("aldi", "salmon-250g"), ("aldi", "pizza-margherita"), ("plus", "salmon-250g"), ("dirk", "tea-40"),
           ("aldi", "chocolate-180g"), ("aldi", "dish-soap-500ml"), ("aldi", "crisps-200g"), ("aldi", "tea-40"), ("aldi", "muesli-750g")}
NOT_ONLINE = {("dirk", "eggs-10"), ("dirk", "chicken-breast-kg"), ("dirk", "bananas-kg"), ("plus", "ice-cream-1l"), ("dirk", "salmon-250g")}

products = []
for grp in G:
    for ch in CHAINS:
        if ch["fetched"] == "none": continue
        key = (ch["id"], grp["id"])
        if key in MISSING: continue
        if grp["id"] in SPECIALTY_AT and ch["id"] not in SPECIALTY_AT[grp["id"]]: continue
        if key in FIXED:
            cents = FIXED[key]
        else:
            jitter = random.uniform(-0.06, 0.06)
            cents = int(round(grp["base"] * ch["factor"] * (1 + jitter)))
            cents = max(29, cents)
            # shelf-price endings
            if cents % 10 not in (9, 5): cents = cents - (cents % 10) + 9
        if grp["brand"]:
            if ch["id"] == "aldi":
                tier, brand = "house_brand_substitute", ch["house"]
                name = f"{ch['house']} {grp['hint'].lower()} {grp['size'] or ''}".strip()
            else:
                tier, brand = "exact", grp["brand"]
                name = f"{grp['brand']} {grp['hint'].lower()} {grp['size'] or ''}".strip()
        else:
            tier, brand = "exact", ch["house"]
            name = f"{ch['house']} {grp['hint'].lower()} {grp['size'] or ''}".strip()
        if ch["id"] == "aldi" and grp["brand"]:
            name = f"{ch['house']} {grp['hint'].lower()} {grp['size'] or ''}".strip()
        url = None
        if ch["search_url"] and ch["sells_online"]:
            url = ch["search_url"].replace("{q}", (grp["hint"] or grp["name"]).replace(" ", "%20"))
        products.append(dict(chain=ch["id"], group=grp["id"], name=name, brand=brand, size=grp["size"],
                             size_amount=grp["grams"], size_unit=size_unit(grp["grams"], grp["size"]), unit_price_cents=unit_price_cents(cents, grp["grams"]),
                             price_cents=cents, tier=tier, url=url, online=ch["sells_online"] and key not in NOT_ONLINE))

seed = dict(
    catalogue_version="dev-sample-2026-10-30",
    source="Development sample. Made-up prices in the shape of the daily catalogue; not from any supermarket.",
    chains=[{k: v for k, v in c.items() if k not in ("house", "factor")} for c in CHAINS],
    groups=[{k: v for k, v in grp.items() if k not in ("base", "grams")} for grp in G],
    products=products,
)
print(json.dumps(seed, ensure_ascii=False, indent=1))
