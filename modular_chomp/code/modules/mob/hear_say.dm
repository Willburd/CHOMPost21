/*
/mob/living/carbon/human/special_mentions()
	var/datum/job/J = SSjob.get_job(job)
	if(length(J?.departments))
		var/list/dept_list = J.departments.Copy()
		for(var/dept in dept_list)
			var/datum/department/dept_dat = SSjob.department_datums[dept]
			dept_list += dept_dat.short_name
		if(mind && mind.role_alt_title)
			dept_list += mind.role_alt_title
		return dept_list + J.title
	return ..() + list(job)
*/
