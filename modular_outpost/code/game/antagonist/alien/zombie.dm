GLOBAL_DATUM(zombies, /datum/antagonist/zombie)

// Inherits most of its vars from the base datum.
/datum/antagonist/zombie
	id = MODE_ZOMBIE
	role_text = "Zombie"               // special_role text.
	role_text_plural = "Zombie"       // As above but plural.
	bantype = "zombies"
	hard_cap = 12
	initial_spawn_target = 2
	welcome_text = "Brraaaaiinnnnnssssss....!"
	antag_sound = 'sound/goonstation/spooky/Meatzone_BreathingSlow.ogg'
	protected_jobs = list("Security Officer", "Warden", "Detective", "Internal Affairs Agent", "Head of Security", "Site Manager")
	role_type = BE_CULTIST
	antag_indicator = "brainworm"
	flags = ANTAG_OVERRIDE_MOB | ANTAG_RANDSPAWN | ANTAG_OVERRIDE_JOB | ANTAG_VOTABLE | ANTAG_IMPLANT_IMMUNE | ANTAG_CHOOSE_NAME
	victory_text = "Zombies win - more later"
	loss_text = "Zombies lost - more later!"
	victory_feedback_tag = "win - zombies overran the station"
	loss_feedback_tag = "loss - staff survived the infestation"
	can_speak_aooc = TRUE	// Hoardsenses tingling

	var/infestationglobalgoal = 0 // object above minimum required to win
	var/infestationminimum = 0 // minimum to spawn from the graves

/datum/antagonist/zombie/New()
	..()
	GLOB.zombies = src
	infestationminimum = rand(13,26);
	infestationglobalgoal = rand(5,8); // lowpop

/datum/antagonist/zombie/create_objectives(datum/mind/zombie)
	if(!..())
		return
	var/datum/objective/zombieinfestation/zombie_objective = new
	zombie_objective.owner = zombie
	zombie.objectives += zombie_objective
	// TODO zombie infestation objectives

/datum/antagonist/zombie/equip(mob/living/carbon/human/zombie_mob)
	if(!..())
		return 0
	zombie_mob.become_zombie()


// Admin zombie tools
ADMIN_VERB(spawn_zombie, R_EVENT, "Spawn Zombie", "Spawns a zombie from a selectable list of the current crew.", ADMIN_CATEGORY_EVENTS)
	var/list/checks = list()
	for(var/client/C in GLOB.clients)
		if(C)
			checks["[C.ckey]"] = C
	var/CK = tgui_input_list(user,"Choose a client to spawn a zombie from","Zombie spawn",checks)
	if(!CK)
		return
	var/client/spawn_client = checks[CK]
	var/datum/event/badbody/env = new(external_use = TRUE) // The fact someone already coded a fix as external_use is a godsend
	var/turf/T = get_turf(user.mob.loc)
	if(!T)
		return

	var/mob/living/carbon/human/badbody = env.spawn_body(spawn_client,T)
	spawn(1)
		var/datum/component/badbody/B = badbody.AddComponent(/datum/component/badbody)
		B.harm_body()
		badbody.become_zombie()
		log_world("## DEBUG: successfully spawned zombie [badbody.real_name] at [T.x] [T.y] [T.z].")
		qdel(env)

/mob/living/carbon/human/vv_get_dropdown()
	. = ..()
	VV_DROPDOWN_OPTION(VV_HK_MAKE_INTO_NPC_ZOMBIE, "Make Zombie")

/mob/living/carbon/human/vv_do_topic(list/href_list)
	. = ..()
	if(!.)
		return
	if(href_list[VV_HK_MAKE_INTO_NPC_ZOMBIE])
		if(!check_rights(R_EVENT))
			return
		become_zombie()

/mob/living/carbon/human/proc/become_zombie()
	qdel(GetComponent(/datum/component/badbody))
	AddComponent(/datum/component/necromorph)

	faction = "zombie"
	if(client || teleop)
		return
	if(ai_holder)	//Cleaning up the original ai
		var/ai_holder_old = ai_holder
		ai_holder = null
		qdel(ai_holder_old)
	ai_holder_type = /datum/ai_holder/hostile/npc_zombies
	initialize_ai_holder()
	a_intent = I_HURT
	AdjustSleeping(-100)
	say_list = new /datum/say_list/zombie()


// AI human zombies
/datum/ai_holder/hostile/npc_zombies
	hostile = TRUE
	wander = TRUE
	speak_chance = 10

/datum/say_list/zombie
	speak = list(
		"Gruuhhh...",
		"Rgghhff...",
		"Brains...",
		"Gruuhh...",
		"Ouughh...",
		"Rhhgghhh..."
	)
	emote_hear = list(
		"Gruuhhh...?",
		"Rgghhff...?",
		"Gruuhh...?",
	)
	emote_see = list(
		"turns their head.",
		"looks at you.",
		"stares at you."
	)
	say_maybe_target = list()
	say_got_target = list()
