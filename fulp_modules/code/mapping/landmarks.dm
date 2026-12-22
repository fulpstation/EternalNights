#define JOB_START_HELPER(job_type, job_name)	\
	/obj/effect/landmark/start/darkpack/##job_type {	\
		name = ##job_name; \
		icon = 'fulp_modules/icons/jobs/landmarks.dmi'; \
		icon_state = ##job_name; \
	}

/obj/effect/landmark/start/darkpack/primogen/brujah
	name = JOB_PRIMOGEN_BRUJAH
	icon = 'fulp_modules/icons/jobs/landmarks.dmi'
	icon_state = JOB_PRIMOGEN_BRUJAH

//JOB_START_HELPER(primogen/brujah, JOB_PRIMOGEN_BRUJAH)

#undef JOB_START_HELPER
