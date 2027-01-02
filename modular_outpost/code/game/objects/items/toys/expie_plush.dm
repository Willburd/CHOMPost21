//Sprite from SS14 Main. Sprited by Orsoniks (rivey0 on discord)
// OP21: If you port this upstream to virgo, please do it properly with the dmi sprites moved to the correct files. This is a hackjob to avoid editing upstream dmis.
/obj/item/toy/plushie/expie
	name = "Experiment Plushie"
	icon = 'modular_zubbers/icons/obj/toys/plushes.dmi'
	icon_state = "expie"
	desc = "A plushie of a canid of sorts. It yearns to be detonated on a landmine."
	default_worn_icon = 'modular_zubbers/icons/mob/inhands/items/plushes_hand.dmi'
	attack_verb = list("bark", "growl", "whine")
	squeeze_sound = 'sound/voice/bork.ogg'
	pokephrase = "Bark!"
	slot_flags = SLOT_HEAD

/obj/item/toy/plushie/expie/Initialize(mapload)
	. = ..()
	RegisterSignal(src, COMSIG_REAGENT_EXPOSE_OBJ, PROC_REF(reagent_splashed))
	update_icon()

/obj/item/toy/plushie/expie/Destroy()
	UnregisterSignal(src, COMSIG_REAGENT_EXPOSE_OBJ)
	. = ..()

/obj/item/toy/plushie/expie/update_icon()
	. = ..()
	item_state_slots = SHARED_LIST(list(slot_r_hand_str = "[icon_state]_R", slot_l_hand_str = "[icon_state]_L", slot_head_str = "[icon_state]_H")) // Hacky

/obj/item/toy/plushie/expie/proc/reagent_splashed(datum/source, datum/reagent/reagent, amount) //spill milk on the expie to make it milky
	if(istype(src,/obj/item/toy/plushie/expie/milky))
		return
	if(reagent.id != REAGENT_ID_MILK)
		return
	name = /obj/item/toy/plushie/expie/milky::name
	desc = /obj/item/toy/plushie/expie/milky::desc
	icon_state = /obj/item/toy/plushie/expie/milky::icon_state
	update_icon()

/obj/item/toy/plushie/expie/milky
	name = "Milky Plushie"
	desc = "A plushie of snowy-white, furred canid. Maybe it'll trade something with you?"
	icon_state = "milky"


/obj/item/toy/plushie/expie/milky/neuman
	name = "Neuman"
	gender = MALE
	desc = "He's not impressed, he can play those kinds of games too."

/obj/item/toy/plushie/expie/milky/neuman/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/edit_complainer)


/obj/item/toy/plushie/expie/zillibar
	name = "Zillibar"
	gender = MALE
	desc = "They watch the gates of the abyss."
	var/static/total_alive = 0
	var/static/judgement_count = 0
	var/static/total_dels = 0
	var/static/total_hard_dels = 0
	var/static/last_cache_time = 0

/obj/item/toy/plushie/expie/zillibar/Initialize(mapload)
	. = ..()
	if(mapload)
		addtimer(CALLBACK(src, PROC_REF(spawn_gift)), 1 HOUR, TIMER_DELETE_ME)

/obj/item/toy/plushie/expie/zillibar/proc/spawn_gift()
	update_the_abyss()
	if(total_hard_dels > 0)
		return
	if(!length(GLOB.unique_gamma_loot))
		return
	var/thing = pick(GLOB.unique_gamma_loot)
	new thing(get_turf(src))
	message_admins("Zillibar gifted a [thing], for a round with no harddels in the first hour!")

/obj/item/toy/plushie/expie/zillibar/proc/update_the_abyss()
	if((last_cache_time + 10 SECONDS) >= world.time)
		return
	total_dels = 0
	total_hard_dels = 0
	total_alive = length(world.contents)
	for(var/path in SSgarbage.items)
		var/datum/qdel_item/I = SSgarbage.items[path]
		total_dels += I.qdels
		total_hard_dels += I.hard_deletes
	judgement_count = 0
	for (var/list/L in SSgarbage.queues)
		judgement_count += length(L)
	last_cache_time = world.time

/obj/item/toy/plushie/expie/zillibar/examine(mob/user)
	. = ..()
	update_the_abyss()
	. += "[num2text(total_alive,30)] souls reside amoung us. [judgement_count] await their judgement. [num2text(total_dels,30)] souls have passed the gates of oblivion. [total_hard_dels ? total_hard_dels : "None"] [total_hard_dels == 1 ? "has" : "have"] gone unwillingly."
