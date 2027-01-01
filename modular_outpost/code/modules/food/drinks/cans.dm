/obj/item/reagent_containers/food/drinks/cans/canned_air
	name = "canned air"
	desc = "If you ever wondered where air came from..."
	icon = 'icons/obj/drinks.dmi'
	icon_state = "base_can"
	center_of_mass_x = 16
	center_of_mass_y = 10

/obj/item/reagent_containers/food/drinks/cans/canned_air/Initialize(mapload)
	. = ..()
	reagents.add_reagent(REAGENT_ID_OXYGEN, 6)
	reagents.add_reagent(REAGENT_ID_NITROGEN, 24)
