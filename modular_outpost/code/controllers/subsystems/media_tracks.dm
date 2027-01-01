/datum/controller/subsystem/media_tracks/proc/reload_all_tracks()
	var/client/C = usr?.client
	if(!check_rights(R_DEBUG|R_FUN))
		return

	QDEL_LIST(all_tracks)
	QDEL_LIST(jukebox_tracks)
	QDEL_LIST(lobby_tracks)
	QDEL_LIST(casino_tracks)

	load_tracks()
	sort_tracks()

	to_chat(C, span_warning("Media list reloaded."))
