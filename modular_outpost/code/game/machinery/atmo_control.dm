/obj/machinery/computer/general_air_control/storage_monitor/es_outpost
	name = "Atmospheric Network Monitor"
	desc = "Monitors gas pressures in the atmospheric pipe system."
	//1444
	frequency = ATMOMETER_FREQ
	sensors = list(
		"dist_main_meter"="Distribution Root",
		"scrub_main_meter"="Scrubbers Root",
		"eng_sup"="Engineering Supply",
		"eng_scb"="Engineering Scrubbers",
		"crg_sup"="Cargo Supply",
		"crg_scb"="Cargo Scrubbers",
		"sec_sup"="Security Supply",
		"sec_scb"="Security Scrubbers",
		"med_sup"="Medical Supply",
		"med_scb"="Medical Scrubbers",
		"viro_sup"="Voxbox Supply",
		"viro_scb"="Voxbox Scrubbers",
		"civ_sup"="Civilian Supply",
		"civ_scb"="Civilian Scrubbers",
		"wst_sup"="Waste Dept. Supply",
		"wst_scb"="Waste Dept. Scrubbers",
		)


/obj/machinery/meter/preset/eng_sup
	name = "Engineering Supply Meter"
	id = "eng_sup"

/obj/machinery/meter/preset/eng_scb
	name = "Engineering Scrubbers Meter"
	id = "eng_scb"

/obj/machinery/meter/preset/crg_sup
	name = "Cargo Supply Meter"
	id = "crg_sup"

/obj/machinery/meter/preset/crg_scb
	name = "Cargo Scrubbers Meter"
	id = "crg_scb"

/obj/machinery/meter/preset/sec_sup
	name = "Security Supply Meter"
	id = "sec_sup"

/obj/machinery/meter/preset/sec_scb
	name = "Security Scrubbers Meter"
	id = "sec_scb"

/obj/machinery/meter/preset/med_sup
	name = "Medical Supply Meter"
	id = "med_sup"

/obj/machinery/meter/preset/med_scb
	name = "Medical Scrubbers Meter"
	id = "med_scb"

/obj/machinery/meter/preset/viro_sup
	name = "Voxbox Supply Meter"
	id = "viro_sup"

/obj/machinery/meter/preset/viro_scb
	name = "Voxbox Scrubbers Meter"
	id = "viro_scb"

/obj/machinery/meter/preset/civ_sup
	name = "Civilian Supply Meter"
	id = "civ_sup"

/obj/machinery/meter/preset/civ_scb
	name = "Civilian Scrubbers Meter"
	id = "civ_scb"

/obj/machinery/meter/preset/wst_sup
	name = "Waste Dept. Supply Meter"
	id = "wst_sup"

/obj/machinery/meter/preset/wst_scb
	name = "Waste Dept. Scrubbers Meter"
	id = "wst_scb"
