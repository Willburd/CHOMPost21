/obj/item/stack/medical/proc/get_wounds_in_priority_order(list/wound_list)
	var/alist/wound_priority = alist()
	for(var/datum/wound/W in wound_list)
		var/priority = W.damage
		if(W.bandaged) // Already bandaged, disregard
			priority -= 200
		else
			priority += (W.germ_level * 0.25)
			priority += (W.bleed_timer * 0.25)
			if(W.damage > W.bleed_threshold) // Wounds that won't heal without bandages have priority
				priority += 50

		while("[priority]" in wound_priority) // Ensure we are unique
			priority -= 0.01
		wound_priority["[priority]"] = W

	var/list/final_wounds = list() // Return list expects to be a normal list
	for(var/priority in sortList(wound_priority))
		final_wounds.Add(wound_priority[priority])
	return final_wounds
