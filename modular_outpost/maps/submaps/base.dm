/area/submap
	name = "Submap Area"
	icon_state = "submap"
	ambience = AMBIENCE_RUINS
	flags = AREA_FLAG_IS_NOT_PERSISTENT | AREA_FORBID_EVENTS | AREA_SECRET_NAME

/area/submap/event //To be used for Events not for regular PoIs
	name = "Unknown"
	requires_power = FALSE

/area/submap/event/has_open_space
	base_turf = /turf/simulated/open
