#!/usr/bin/env bash
# colors.sh — Paleta de colores con autocompletado por Tab
# Uso: source colors.sh
#      color <grupo> <nombre>     → imprime muestra del color
#      color list [grupo]         → lista colores disponibles
#
# Grupos: rojo naranja amarillo verde azul morado rosa cafe negro gris blanco

# ─── Paletas ────────────────────────────────────────────────────────────────

declare -A rojo=(
	["red"]='\x1b[38;5;160m' ["cherry_red"]='\x1b[38;5;88m'
	["rose"]='\x1b[38;5;160m' ["jam"]='\x1b[38;5;52m'
	["merlot"]='\x1b[38;5;52m' ["garnet"]='\x1b[38;5;52m'
	["crimson"]='\x1b[38;5;124m' ["ruby"]='\x1b[38;5;88m'
	["scarlet"]='\x1b[38;5;88m' ["wine"]='\x1b[38;5;52m'
	["brick"]='\x1b[38;5;88m' ["apple"]='\x1b[38;5;124m'
	["mahogany"]='\x1b[38;5;52m' ["blood"]='\x1b[38;5;52m'
	["sangria_red"]='\x1b[38;5;52m' ["berry"]='\x1b[38;5;88m'
	["currant"]='\x1b[38;5;52m' ["blush_red"]='\x1b[38;5;131m'
	["candy"]='\x1b[38;5;160m' ["lipstick"]='\x1b[38;5;124m'
	["carmine"]='\x1b[38;5;88m' ["persian_red"]='\x1b[38;5;160m'
	["vermilion"]='\x1b[38;5;88m' ["imperial_red"]='\x1b[38;5;167m'
	["indian_red"]='\x1b[38;5;167m' ["chili_red"]='\x1b[38;5;160m'
	["maroon"]='\x1b[38;5;88m' ["fire_brick"]='\x1b[38;5;124m'
	["desire"]='\x1b[38;5;167m' ["raspberry"]='\x1b[38;5;161m'
	["candy_apple"]='\x1b[38;5;196m' ["hibiscus"]='\x1b[38;5;161m'
	["us_flag"]='\x1b[38;5;124m' ["ferrari"]='\x1b[38;5;196m'
	["burgundy"]='\x1b[38;5;88m' ["dark_red"]='\x1b[38;5;88m'
	["prismatic_red"]='\x1b[38;5;160m' ["49ers_red"]='\x1b[38;5;124m'
	["cardinals_red"]='\x1b[38;5;124m' ["ajax_red"]='\x1b[38;5;160m'
	["alabama_crimson"]='\x1b[38;5;88m' ["alizarin_crimson"]='\x1b[38;5;160m'
	["amaranth_red"]='\x1b[38;5;167m' ["american_rose"]='\x1b[38;5;197m'
	["angels_red"]='\x1b[38;5;124m' ["arsenal_red"]='\x1b[38;5;160m'
	["auburn_red"]='\x1b[38;5;124m' ["bu_scarlet"]='\x1b[38;5;160m'
	["bills_red"]='\x1b[38;5;124m' ["bittersweet_shimmer"]='\x1b[38;5;131m'
)

declare -A naranja=(
	["orange"]='\x1b[38;5;202m' ["tangerine"]='\x1b[38;5;208m'
	["merigold"]='\x1b[38;5;214m' ["cider"]='\x1b[38;5;130m'
	["rust"]='\x1b[38;5;124m' ["ginger"]='\x1b[38;5;130m'
	["tiger"]='\x1b[38;5;202m' ["fire"]='\x1b[38;5;166m'
	["bronze"]='\x1b[38;5;130m' ["cantaloupe"]='\x1b[38;5;216m'
	["apricot"]='\x1b[38;5;208m' ["clay"]='\x1b[38;5;130m'
	["honey"]='\x1b[38;5;172m' ["carrot"]='\x1b[38;5;202m'
	["squash"]='\x1b[38;5;166m' ["spice"]='\x1b[38;5;88m'
	["marmalade"]='\x1b[38;5;166m' ["amber"]='\x1b[38;5;88m'
	["sandstone"]='\x1b[38;5;166m' ["yam"]='\x1b[38;5;166m'
	["tangelo"]='\x1b[38;5;202m' ["flame"]='\x1b[38;5;196m'
	["fulvous"]='\x1b[38;5;208m' ["dark_orange"]='\x1b[38;5;208m'
	["vivid_orange"]='\x1b[38;5;202m' ["orange-red"]='\x1b[38;5;202m'
	["metallic_orange"]='\x1b[38;5;166m' ["pumpkin"]='\x1b[38;5;202m'
	["smashed_pumpkin"]='\x1b[38;5;202m' ["international_orange"]='\x1b[38;5;202m'
	["spanish_orange"]='\x1b[38;5;202m' ["princeton_orange"]='\x1b[38;5;208m'
	["deep_saffron"]='\x1b[38;5;215m' ["alloy_orange"]='\x1b[38;5;166m'
	["halloween_orange"]='\x1b[38;5;202m' ["gamboge"]='\x1b[38;5;172m'
	["medium_vermilion"]='\x1b[38;5;166m' ["pastel_orange"]='\x1b[38;5;214m'
	["philippine_orange"]='\x1b[38;5;202m' ["royal_orange"]='\x1b[38;5;208m'
	["coral"]='\x1b[38;5;209m' ["dark_coral"]='\x1b[38;5;167m'
	["cadmium_orange"]='\x1b[38;5;208m' ["rajah"]='\x1b[38;5;215m'
	["mango_tango"]='\x1b[38;5;208m' ["orange_peel"]='\x1b[38;5;214m'
	["vivid_tangelo"]='\x1b[38;5;202m' ["persimmon"]='\x1b[38;5;166m'
	["browns_orange"]='\x1b[38;5;196m' ["burnt_orange"]='\x1b[38;5;166m'
)

declare -A amarillo=(
	["tan"]='\x1b[38;5;187m' ["beige"]='\x1b[38;5;186m'
	["macaroon"]='\x1b[38;5;221m' ["hazel_wood"]='\x1b[38;5;144m'
	["granola"]='\x1b[38;5;179m' ["oat"]='\x1b[38;5;222m'
	["egg_nog"]='\x1b[38;5;222m' ["fawn"]='\x1b[38;5;179m'
	["sugar_cookie"]='\x1b[38;5;229m' ["sand"]='\x1b[38;5;179m'
	["sepia"]='\x1b[38;5;179m' ["latte"]='\x1b[38;5;179m'
	["oyster"]='\x1b[38;5;187m' ["biscotti"]='\x1b[38;5;221m'
	["parmesan"]='\x1b[38;5;229m' ["hazelnut"]='\x1b[38;5;179m'
	["sandcastle"]='\x1b[38;5;179m' ["buttermilk"]='\x1b[38;5;229m'
	["sand_dollar"]='\x1b[38;5;187m' ["shortbread"]='\x1b[38;5;222m'
	["citrine"]='\x1b[38;5;184m' ["flax"]='\x1b[38;5;186m'
	["xanthic"]='\x1b[38;5;226m' ["sunshine_yellow"]='\x1b[38;5;226m'
	["canary_yellow"]='\x1b[38;5;226m' ["lemon_yellow"]='\x1b[38;5;226m'
	["pale_goldenrod"]='\x1b[38;5;186m' ["light_khaki"]='\x1b[38;5;186m'
	["clover_lime"]='\x1b[38;5;221m' ["royal_yellow"]='\x1b[38;5;221m'
	["gold"]='\x1b[38;5;220m' ["safety_yellow"]='\x1b[38;5;220m'
	["laguna"]='\x1b[38;5;221m' ["bright_yellow"]='\x1b[38;5;226m'
	["greenish_yellow"]='\x1b[38;5;185m' ["sunflower"]='\x1b[38;5;220m'
	["bumblebee"]='\x1b[38;5;220m' ["butter"]='\x1b[38;5;227m'
	["yellow_tan"]='\x1b[38;5;221m' ["banana"]='\x1b[38;5;220m'
	["tuscany"]='\x1b[38;5;220m' ["dijon"]='\x1b[38;5;136m'
	["mustard"]='\x1b[38;5;221m' ["maximum_yellow"]='\x1b[38;5;226m'
	["mellow_yellow"]='\x1b[38;5;221m' ["unmellow_yellow"]='\x1b[38;5;227m'
	["lemon_curry"]='\x1b[38;5;178m' ["aureolin"]='\x1b[38;5;226m'
	["electric_yellow"]='\x1b[38;5;226m' ["pastel_yellow"]='\x1b[38;5;227m'
)

declare -A verde=(
	["green"]='\x1b[38;5;34m' ["chartreuse"]='\x1b[38;5;154m'
	["juniper"]='\x1b[38;5;22m' ["sage"]='\x1b[38;5;65m'
	["lime"]='\x1b[38;5;155m' ["fern"]='\x1b[38;5;71m'
	["olive"]='\x1b[38;5;107m' ["emerald"]='\x1b[38;5;28m'
	["pear"]='\x1b[38;5;70m' ["moss"]='\x1b[38;5;22m'
	["shamrock"]='\x1b[38;5;34m' ["seafoam"]='\x1b[38;5;49m'
	["pine"]='\x1b[38;5;22m' ["parakeet"]='\x1b[38;5;41m'
	["mint"]='\x1b[38;5;158m' ["seaweed"]='\x1b[38;5;22m'
	["pickle"]='\x1b[38;5;64m' ["pistachio"]='\x1b[38;5;151m'
	["basil"]='\x1b[38;5;22m' ["crocodile"]='\x1b[38;5;64m'
	["amazon"]='\x1b[38;5;29m' ["avocado"]='\x1b[38;5;64m'
	["celadon"]='\x1b[38;5;151m' ["forest_green"]='\x1b[38;5;22m'
	["hunter_green"]='\x1b[38;5;29m' ["artichoke_green"]='\x1b[38;5;101m'
	["jungle_green"]='\x1b[38;5;36m' ["tropical_rainforest"]='\x1b[38;5;29m'
	["persian_green"]='\x1b[38;5;36m' ["sea_green"]='\x1b[38;5;29m'
	["jade_green"]='\x1b[38;5;35m' ["laurel_green"]='\x1b[38;5;108m'
	["army_green"]='\x1b[38;5;58m' ["kelly_green"]='\x1b[38;5;34m'
	["paris_green"]='\x1b[38;5;78m' ["pakistan_green"]='\x1b[38;5;22m'
	["spring"]='\x1b[38;5;49m' ["chateau"]='\x1b[38;5;35m'
	["swamp"]='\x1b[38;5;108m' ["mantis"]='\x1b[38;5;77m'
	["fun"]='\x1b[38;5;29m' ["viridian"]='\x1b[38;5;65m'
	["reseda_green"]='\x1b[38;5;65m' ["verdun"]='\x1b[38;5;64m'
	["castleton_green"]='\x1b[38;5;23m' ["bottle_green"]='\x1b[38;5;29m'
	["cadmium_green"]='\x1b[38;5;22m' ["camouflage_green"]='\x1b[38;5;101m'
	["dollar_bill"]='\x1b[38;5;107m' ["inchworm"]='\x1b[38;5;155m'
)

declare -A azul=(
	["blue"]='\x1b[38;5;61m' ["slate"]='\x1b[38;5;243m'
	["sky"]='\x1b[38;5;45m' ["navy"]='\x1b[38;5;17m'
	["indigo"]='\x1b[38;5;17m' ["cobalt"]='\x1b[38;5;20m'
	["teal"]='\x1b[38;5;73m' ["ocean"]='\x1b[38;5;23m'
	["azure"]='\x1b[38;5;19m' ["cerulean"]='\x1b[38;5;31m'
	["lapis"]='\x1b[38;5;20m' ["aegean"]='\x1b[38;5;24m'
	["blueberry"]='\x1b[38;5;17m' ["denim"]='\x1b[38;5;17m'
	["admiral"]='\x1b[38;5;18m' ["sapphire"]='\x1b[38;5;73m'
	["arctic"]='\x1b[38;5;123m' ["turquoise"]='\x1b[38;5;44m'
	["steel"]='\x1b[38;5;67m' ["powder_blue"]='\x1b[38;5;152m'
	["force_blue"]='\x1b[38;5;25m' ["baby_blue"]='\x1b[38;5;117m'
	["beau_blue"]='\x1b[38;5;153m' ["little_boy_blue"]='\x1b[38;5;75m'
	["tiffany_blue"]='\x1b[38;5;116m' ["carolina_blue"]='\x1b[38;5;39m'
	["turkish_blue"]='\x1b[38;5;66m' ["maya_blue"]='\x1b[38;5;74m'
	["cornflower_blue"]='\x1b[38;5;68m' ["blue_sapphire"]='\x1b[38;5;24m'
	["egyptian_blue"]='\x1b[38;5;19m' ["yale_blue"]='\x1b[38;5;25m'
	["peacock"]='\x1b[38;5;26m' ["persian_blue"]='\x1b[38;5;20m'
	["french_blue"]='\x1b[38;5;26m' ["iris_blue"]='\x1b[38;5;61m'
	["glacial_blue"]='\x1b[38;5;111m' ["glaucous"]='\x1b[38;5;103m'
	["olympic_blue"]='\x1b[38;5;26m' ["prussian_blue"]='\x1b[38;5;17m'
)

declare -A morado=(
	["purple"]='\x1b[38;5;55m' ["violet"]='\x1b[38;5;92m'
	["lavender"]='\x1b[38;5;183m' ["plum"]='\x1b[38;5;96m'
	["lilac"]='\x1b[38;5;183m' ["mauve"]='\x1b[38;5;182m'
	["grape"]='\x1b[38;5;55m' ["orchid"]='\x1b[38;5;170m'
	["eggplant"]='\x1b[38;5;53m' ["amethyst"]='\x1b[38;5;98m'
	["iris"]='\x1b[38;5;62m' ["byzantium"]='\x1b[38;5;55m'
	["wisteria"]='\x1b[38;5;146m' ["thistle"]='\x1b[38;5;182m'
	["heliotrope"]='\x1b[38;5;177m' ["periwinkle"]='\x1b[38;5;104m'
	["african_violet"]='\x1b[38;5;133m' ["blue_violet"]='\x1b[38;5;57m'
	["dark_violet"]='\x1b[38;5;92m' ["electric_violet"]='\x1b[38;5;129m'
	["french_violet"]='\x1b[38;5;93m' ["medium_purple"]='\x1b[38;5;98m'
	["royal_purple"]='\x1b[38;5;56m' ["dark_purple"]='\x1b[38;5;53m'
)

declare -A rosa=(
	["pink"]='\x1b[38;5;211m' ["blush_pink"]='\x1b[38;5;218m'
	["watermelon"]='\x1b[38;5;211m' ["flamingo"]='\x1b[38;5;211m'
	["rouge"]='\x1b[38;5;204m' ["light_salmon"]='\x1b[38;5;217m'
	["coral_pink"]='\x1b[38;5;209m' ["peach"]='\x1b[38;5;210m'
	["strawberry"]='\x1b[38;5;203m' ["rosewood"]='\x1b[38;5;131m'
	["lemonade"]='\x1b[38;5;218m' ["taffy"]='\x1b[38;5;212m'
	["bubblegum"]='\x1b[38;5;205m' ["ballet_slipper"]='\x1b[38;5;211m'
	["lemonade_crepe"]='\x1b[38;5;181m' ["magenta_process"]='\x1b[38;5;162m'
	["hot_pink"]='\x1b[38;5;198m' ["amaranth_pink"]='\x1b[38;5;197m'
	["razzmatazz"]='\x1b[38;5;161m' ["carnation"]='\x1b[38;5;218m'
	["salmon"]='\x1b[38;5;210m' ["light_pink"]='\x1b[38;5;217m'
	["pastel_pink"]='\x1b[38;5;224m' ["cherry_blossom"]='\x1b[38;5;217m'
	["baby_pink"]='\x1b[38;5;181m' ["dark_pink"]='\x1b[38;5;168m'
	["bright_pink"]='\x1b[38;5;198m' ["neon_pink"]='\x1b[38;5;205m'
	["magenta"]='\x1b[38;5;201m' ["tulip_pink"]='\x1b[38;5;210m'
	["piggy_pink"]='\x1b[38;5;224m' ["cotton_candy"]='\x1b[38;5;218m'
	["cameo_pink"]='\x1b[38;5;181m' ["french_pink"]='\x1b[38;5;198m'
	["persian_pink"]='\x1b[38;5;212m' ["candy_pink"]='\x1b[38;5;167m'
	["cherry_pink"]='\x1b[38;5;161m' ["dark_terra_cotta"]='\x1b[38;5;167m'
	["deep_pink"]='\x1b[38;5;198m' ["dust_storm"]='\x1b[38;5;224m'
	["wild_strawberry"]='\x1b[38;5;205m' ["rubine_red"]='\x1b[38;5;161m'
	["hollywood_cerise"]='\x1b[38;5;199m' ["mexican_pink"]='\x1b[38;5;162m'
	["steel_pink"]='\x1b[38;5;161m' ["rose_bonbon"]='\x1b[38;5;205m'
)

declare -A cafe=(
	["brown_oil"]='\x1b[38;5;232m' ["roasted_coffee"]='\x1b[38;5;236m'
	["mocha"]='\x1b[38;5;234m' ["peanut_brown"]='\x1b[38;5;94m'
	["carob"]='\x1b[38;5;235m' ["hickory"]='\x1b[38;5;52m'
	["wood"]='\x1b[38;5;236m' ["pecan"]='\x1b[38;5;52m'
	["walnut"]='\x1b[38;5;52m' ["caramel"]='\x1b[38;5;88m'
	["gingerbread"]='\x1b[38;5;52m' ["syrup"]='\x1b[38;5;52m'
	["dark_chocolate"]='\x1b[38;5;52m' ["tortilla"]='\x1b[38;5;137m'
	["umber"]='\x1b[38;5;235m' ["tawny"]='\x1b[38;5;94m'
	["brunette"]='\x1b[38;5;52m' ["cinnamon_brown"]='\x1b[38;5;52m'
	["penny"]='\x1b[38;5;52m' ["cedar_brown"]='\x1b[38;5;237m'
	["beaver"]='\x1b[38;5;137m' ["bistre"]='\x1b[38;5;235m'
	["bole"]='\x1b[38;5;95m' ["burnt_umber"]='\x1b[38;5;88m'
	["cafe_au_lait"]='\x1b[38;5;137m' ["cafe_noir"]='\x1b[38;5;236m'
	["coffee"]='\x1b[38;5;95m' ["deep_coffee"]='\x1b[38;5;95m'
	["copper"]='\x1b[38;5;130m' ["dark_brown"]='\x1b[38;5;94m'
	["taupe"]='\x1b[38;5;237m' ["ecru"]='\x1b[38;5;144m'
	["golden_brown"]='\x1b[38;5;94m' ["khaki"]='\x1b[38;5;180m'
	["ochre"]='\x1b[38;5;166m' ["light_brown"]='\x1b[38;5;130m'
	["saddle_brown"]='\x1b[38;5;130m' ["russet"]='\x1b[38;5;94m'
	["sienna"]='\x1b[38;5;130m' ["antique_brass"]='\x1b[38;5;173m'
	["burlywood"]='\x1b[38;5;180m' ["peru"]='\x1b[38;5;172m'
	["tumbleweed"]='\x1b[38;5;180m' ["dark_vanilla"]='\x1b[38;5;180m'
	["wood_brown"]='\x1b[38;5;137m' ["chamoisee"]='\x1b[38;5;137m'
	["deer"]='\x1b[38;5;137m' ["dirt"]='\x1b[38;5;137m'
	["coconut"]='\x1b[38;5;95m' ["windsor_tan"]='\x1b[38;5;130m'
)

declare -A negro=(
	["black"]='\x1b[38;5;16m' ["ebony"]='\x1b[38;5;16m'
	["crow"]='\x1b[38;5;232m' ["charcoal"]='\x1b[38;5;235m'
	["midnight"]='\x1b[38;5;16m' ["ink"]='\x1b[38;5;232m'
	["raven"]='\x1b[38;5;16m' ["oil"]='\x1b[38;5;16m'
	["grease"]='\x1b[38;5;232m' ["onyx"]='\x1b[38;5;16m'
	["pitch"]='\x1b[38;5;16m' ["soot"]='\x1b[38;5;232m'
	["sable"]='\x1b[38;5;16m' ["jet_black"]='\x1b[38;5;16m'
	["coal"]='\x1b[38;5;16m' ["metal"]='\x1b[38;5;232m'
	["obsidian"]='\x1b[38;5;16m' ["jade"]='\x1b[38;5;16m'
	["spider"]='\x1b[38;5;16m' ["leather"]='\x1b[38;5;16m'
	["asphalt"]='\x1b[38;5;16m' ["licorice"]='\x1b[38;5;232m'
	["night"]='\x1b[38;5;232m' ["charleston"]='\x1b[38;5;235m'
	["dark_jungle"]='\x1b[38;5;234m' ["eerie_black"]='\x1b[38;5;234m'
	["raisin_black"]='\x1b[38;5;234m' ["smoky_black"]='\x1b[38;5;16m'
	["black_rock"]='\x1b[38;5;17m' ["neutral_black"]='\x1b[38;5;232m'
	["black_denim"]='\x1b[38;5;233m' ["vampire_black"]='\x1b[38;5;16m'
	["cool_black"]='\x1b[38;5;233m' ["frost_black"]='\x1b[38;5;234m'
	["power_black"]='\x1b[38;5;16m' ["premium_black"]='\x1b[38;5;232m'
	["black_magic"]='\x1b[38;5;16m' ["alien_black"]='\x1b[38;5;234m'
	["black_chocolate"]='\x1b[38;5;233m' ["gothic_grape"]='\x1b[38;5;232m'
	["metropolis"]='\x1b[38;5;234m' ["night_shadow"]='\x1b[38;5;234m'
	["dark_raisin"]='\x1b[38;5;232m' ["tea_bag"]='\x1b[38;5;233m'
	["tech_black"]='\x1b[38;5;232m' ["dull_black"]='\x1b[38;5;233m'
	["dark_black"]='\x1b[38;5;16m' ["natural_black"]='\x1b[38;5;16m'
	["retro_black"]='\x1b[38;5;234m' ["deep_black"]='\x1b[38;5;16m'
)

declare -A gris=(
	["gray"]='\x1b[38;5;244m' ["shadow"]='\x1b[38;5;237m'
	["graphite"]='\x1b[38;5;239m' ["iron"]='\x1b[38;5;236m'
	["pewter"]='\x1b[38;5;60m' ["cloud"]='\x1b[38;5;250m'
	["silver"]='\x1b[38;5;146m' ["smoke"]='\x1b[38;5;240m'
	["dark_slate"]='\x1b[38;5;237m' ["anchor"]='\x1b[38;5;238m'
	["ash"]='\x1b[38;5;239m' ["porpoise"]='\x1b[38;5;239m'
	["dove"]='\x1b[38;5;96m' ["fog"]='\x1b[38;5;59m'
	["flint"]='\x1b[38;5;103m' ["charcoal_gray"]='\x1b[38;5;234m'
	["pebble"]='\x1b[38;5;236m' ["lead"]='\x1b[38;5;237m'
	["coin"]='\x1b[38;5;103m' ["fossil"]='\x1b[38;5;243m'
	["arsenic"]='\x1b[38;5;238m' ["nevada"]='\x1b[38;5;242m'
	["scorpion"]='\x1b[38;5;59m' ["battleship_gray"]='\x1b[38;5;102m'
	["carbon_gray"]='\x1b[38;5;59m' ["davys_gray"]='\x1b[38;5;240m'
	["dim_gray"]='\x1b[38;5;242m' ["gray_cloud"]='\x1b[38;5;249m'
	["gray_dolphin"]='\x1b[38;5;240m' ["gray_wolf"]='\x1b[38;5;239m'
	["gunmetal"]='\x1b[38;5;236m' ["marengo"]='\x1b[38;5;240m'
	["medium_gray"]='\x1b[38;5;250m' ["nickel"]='\x1b[38;5;243m'
	["stone_gray"]='\x1b[38;5;245m' ["outer_space"]='\x1b[38;5;238m'
	["rocket_metallic"]='\x1b[38;5;102m' ["silver_chalice"]='\x1b[38;5;145m'
	["smokey_gray"]='\x1b[38;5;242m' ["sonic_gray"]='\x1b[38;5;243m'
	["spanish_gray"]='\x1b[38;5;246m' ["taupe_gray"]='\x1b[38;5;102m'
	["vampire_gray"]='\x1b[38;5;239m' ["x11_gray"]='\x1b[38;5;250m'
	["dark_silver"]='\x1b[38;5;242m' ["pastel_gray"]='\x1b[38;5;252m'
	["misty_gray"]='\x1b[38;5;250m' ["vintage_gray"]='\x1b[38;5;246m'
	["zombie_gray"]='\x1b[38;5;241m' ["perfect_gray"]='\x1b[38;5;247m'
)

declare -A blanco=(
	["white"]='\x1b[38;5;231m' ["pearl"]='\x1b[38;5;231m'
	["alabaster"]='\x1b[38;5;231m' ["snow"]='\x1b[38;5;231m'
	["pale_ivory"]='\x1b[38;5;230m' ["cream"]='\x1b[38;5;230m'
	["eggshell"]='\x1b[38;5;230m' ["cotton"]='\x1b[38;5;231m'
	["chiffon"]='\x1b[38;5;231m' ["pink_salt"]='\x1b[38;5;255m'
	["lace"]='\x1b[38;5;255m' ["coconut_milk"]='\x1b[38;5;231m'
	["linen"]='\x1b[38;5;230m' ["bone"]='\x1b[38;5;188m'
	["daisy"]='\x1b[38;5;231m' ["powder"]='\x1b[38;5;231m'
	["frost"]='\x1b[38;5;231m' ["porcelain"]='\x1b[38;5;231m'
	["parchment"]='\x1b[38;5;230m' ["rice"]='\x1b[38;5;231m'
	["seashell"]='\x1b[38;5;231m' ["peppermint"]='\x1b[38;5;231m'
	["milk"]='\x1b[38;5;231m' ["ghost_white"]='\x1b[38;5;231m'
	["white_smoke"]='\x1b[38;5;255m' ["baby_powder"]='\x1b[38;5;231m'
	["ivory"]='\x1b[38;5;231m' ["floral_white"]='\x1b[38;5;231m'
	["link_white"]='\x1b[38;5;255m' ["rose_white"]='\x1b[38;5;231m'
	["vista_white"]='\x1b[38;5;231m' ["snow_drift"]='\x1b[38;5;231m'
	["island_spice"]='\x1b[38;5;230m' ["soft_peach"]='\x1b[38;5;255m'
	["harp"]='\x1b[38;5;255m' ["magnolia"]='\x1b[38;5;231m'
	["anti-flash_white"]='\x1b[38;5;255m' ["cascading_white"]='\x1b[38;5;231m'
	["cotton_ball"]='\x1b[38;5;231m' ["photon_white"]='\x1b[38;5;230m'
	["white_heat"]='\x1b[38;5;231m' ["whitewash"]='\x1b[38;5;231m'
	["shadow_white"]='\x1b[38;5;254m' ["acoustic_white"]='\x1b[38;5;254m'
	["aircraft_white"]='\x1b[38;5;255m' ["ceramic"]='\x1b[38;5;231m'
	["bright_white"]='\x1b[38;5;231m' ["brilliant_white"]='\x1b[38;5;255m'
)

# ─── Reset ───────────────────────────────────────────────────────────────────
_r='\x1b[0m'

# Lista de grupos disponibles
_COLOR_GROUPS=(rojo naranja amarillo verde azul morado rosa cafe negro gris blanco)

# ─── Función principal ───────────────────────────────────────────────────────
color() {
	local cmd="${1:-}"

	# Sin argumentos → mostrar ayuda
	if [[ -z "$cmd" ]]; then
		echo "Uso:"
		echo "  color <grupo> <nombre>    Muestra una muestra del color"
		echo "  color list [grupo]        Lista los colores del grupo (o todos)"
		echo ""
		echo "Grupos: ${_COLOR_GROUPS[*]}"
		return 0
	fi

	# Subcomando: list
	if [[ "$cmd" == "list" ]]; then
		local target_group="${2:-}"
		local groups_to_show=()

		if [[ -n "$target_group" ]]; then
			groups_to_show=("$target_group")
		else
			groups_to_show=("${_COLOR_GROUPS[@]}")
		fi

		for grp in "${groups_to_show[@]}"; do
			# Verificar que el grupo exista
			if ! declare -p "$grp" &>/dev/null 2>&1; then
				echo "Grupo '$grp' no encontrado." >&2
				continue
			fi

			echo ""
			printf '\x1b[1m=== %s ===\x1b[0m\n' "$grp"
			local -n _pal="$grp"
			for name in $(echo "${!_pal[@]}" | tr ' ' '\n' | sort); do
				local code="${_pal[$name]}"
				printf "  ${code}%-30s${RESET}  %s\n" "$name" "$name"
			done
		done
		echo ""
		return 0
	fi

	# Subcomando: color <grupo> <nombre>
	local group="$cmd"
	local name="${2:-}"

	if [[ -z "$name" ]]; then
		echo "Falta el nombre del color. Uso: color <grupo> <nombre>" >&2
		return 1
	fi

	if ! declare -p "$group" &>/dev/null 2>&1; then
		echo "Grupo '$group' no encontrado. Grupos disponibles: ${_COLOR_GROUPS[*]}" >&2
		return 1
	fi

	local -n _pal="$group"
	local code="${_pal[$name]:-}"

	if [[ -z "$code" ]]; then
		echo "Color '$name' no encontrado en grupo '$group'." >&2
		echo "Usa: color list $group" >&2
		return 1
	fi

	printf "${code}████  %s → %s${RESET}\n" "$group" "$name"
}

# ─── Autocompletado Tab ──────────────────────────────────────────────────────
_color_completions() {
	local cur prev
	cur="${COMP_WORDS[COMP_CWORD]}"
	prev="${COMP_WORDS[COMP_CWORD-1]}"

	case "$COMP_CWORD" in
	1)
		# Primer arg: grupos + "list"
		COMPREPLY=($(compgen -W "list ${_COLOR_GROUPS[*]}" -- "$cur"))
		;;
	2)
		if [[ "$prev" == "list" ]]; then
			# Segundo arg de "list": grupos
			COMPREPLY=($(compgen -W "${_COLOR_GROUPS[*]}" -- "$cur"))
		else
			# Segundo arg de un grupo: nombres de colores
			if declare -p "$prev" &>/dev/null 2>&1; then
				local -n _pal_comp="$prev"
				local names="${!_pal_comp[*]}"
				COMPREPLY=($(compgen -W "$names" -- "$cur"))
			fi
		fi
		;;
	esac
}

complete -F _color_completions color

echo "✓ colors.sh cargado. Escribe: color <TAB> para empezar."
