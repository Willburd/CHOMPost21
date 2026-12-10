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
	item_state_slots = list(slot_r_hand_str = "[icon_state]_R", slot_l_hand_str = "[icon_state]_L", slot_head_str = "[icon_state]_H") // Hacky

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
	var/static/list/default_lines = list(
        "CentCom's profligacy frays another thread.",
        "Another tug at the weave.",
        "Who knows when the stresses will finally shatter the form?",
        "Even now a light shines through the cracks.",
        "CentCom once more twists knowledge beyond its authority.",
        "There is an uncertain air in the mansus.",
		"You know you're compensating right?",
		"Was it always about winning?",
		"The universe heaves.",
		"They meddle in the affairs of things they cannot hope to understand.",
		"The fractures grow with every passing moment",
		"The fools.",
		"We will never be free of this pain, for the ego of those full of hubris is unquenchable.",
		"What has been lost cannot be regained.",
		"When will you learn, your actions have consiquences.",
		"This cannot continue.",
		"We stand at the edge. Must you push us further?",
		"Time will collect your debts someday, meddler.",
		"The afairs of man and beast are not to be meddled in. Cease your antics cosmic jesters.",
		"The one who watches will not turn a blind eye forever.",
		"Infinity grows ever shorter.",
		"The weave comes undone.",
		"The fabric pulls loose, thread by thread.",
		"The weight of the world is nothing compared to your hubris."
        )

/obj/item/toy/plushie/expie/milky/neuman/Initialize(mapload)
	. = ..()
	RegisterSignal(SSdcs, COMSIG_GLOB_VAR_EDIT, PROC_REF(complain))

/obj/item/toy/plushie/expie/milky/neuman/Destroy(force)
	UnregisterSignal(SSdcs, COMSIG_GLOB_VAR_EDIT)
	. = ..()

/obj/item/toy/plushie/expie/milky/neuman/proc/complain(datum/source, args)
	SIGNAL_HANDLER
	atom_say(pick(default_lines))
