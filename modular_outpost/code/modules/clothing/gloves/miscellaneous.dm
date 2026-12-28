/obj/item/clothing/gloves/vox/grinch
	name = "secret santas"
	desc = "Ho ho NO."

/obj/item/clothing/gloves/vox/grinch/Touch(atom/A, proximity)
	if(ismob(A) && ismob(loc))
		var/mob/user = loc // buh buh buh
		var/mob/target = A
		var/atom/target_zone = get_edge_target_turf(user,get_dir(user, target))
		if(!target.anchored)
			target.throw_at(target_zone, 6, 2, user, FALSE)
		target.Weaken(1)
		user.visible_message(span_warning("\The [target] has the holly jollies knocked out of them!"))
		playsound(src, pick('sound/weapons/punch1.ogg','sound/weapons/punch2.ogg','sound/weapons/punch3.ogg','sound/weapons/punch4.ogg'), 100)
		return TRUE
	. = ..()
