/obj/effect/landmark/destroy_airlock
	name = "Destroy Airlock"
	icon_state = "warnmarker"
	var/chance = 0

/obj/effect/landmark/destroy_airlock/Initialize(mapload)
	. = ..()
	if(prob(chance) && locate(/obj/machinery/door/airlock) in get_turf(src))
		addtimer(CALLBACK(src, PROC_REF(handle_break)), 1 SECOND, TIMER_DELETE_ME)

/obj/effect/landmark/destroy_airlock/proc/handle_break()
	var/obj/machinery/door/airlock/breaking = locate() in get_turf(src)
	if(breaking.locked)
		breaking.unlock(TRUE)
	breaking.open(TRUE)
	if(breaking.brace)
		breaking.take_damage(breaking.brace.cur_health)
	breaking.take_damage(breaking.health)
	qdel(src)

/obj/effect/landmark/destroy_airlock/twentyfive
	name = "lDestroy Airlock 25%"
	chance = 25

/obj/effect/landmark/destroy_airlock/fifty
	name = "Destroy Airlock 50%"
	chance = 50

/obj/effect/landmark/destroy_airlock/always_breaks
	name = "Destroy Airlock 100%"
	chance = 100
