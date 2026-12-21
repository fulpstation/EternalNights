#define ADMIN_VERB_VISIBILITY_TG_VERBS "TG Verbs"

ADMIN_VERB(enable_tg_verbs, R_DEBUG, "Enable TG Verbs", "Enable all TG verbs.", ADMIN_CATEGORY_DEBUG)
	SSadmin_verbs.update_visibility_flag(user, ADMIN_VERB_VISIBILITY_TG_VERBS, TRUE)
	BLACKBOX_LOG_ADMIN_VERB("Enable TG Debug Verbs")

ADMIN_VERB_VISIBILITY(disable_tg_verbs, ADMIN_VERB_VISIBILITY_TG_VERBS)
ADMIN_VERB(disable_tg_verbs, R_DEBUG, "Disable TG Verbs", "Disable all TG verbs.", ADMIN_CATEGORY_DEBUG)
	SSadmin_verbs.update_visibility_flag(user, ADMIN_VERB_VISIBILITY_TG_VERBS, FALSE)
	BLACKBOX_LOG_ADMIN_VERB("Disable TG Debug Verbs")


///Admin verb overwrite to hide TG verbs not useful for WoD to de-clutter Admin tabs.
/datum/admin_verb
	var/tg_verb = FALSE

/datum/admin_verb/New()
	if(tg_verb)
		visibility_flag = ADMIN_VERB_VISIBILITY_TG_VERBS
	return ..()

/datum/admin_verb/cmd_admin_add_freeform_ai_law
	tg_verb = TRUE

/datum/admin_verb/check_ai_laws
	tg_verb = TRUE

/datum/admin_verb/toggle_nuke
	tg_verb = TRUE

/datum/admin_verb/change_sec_level
	tg_verb = TRUE

/datum/admin_verb/reta_manual_trigger
	tg_verb = TRUE

/datum/admin_verb/command_report_footnote
	tg_verb = TRUE

/datum/admin_verb/drop_bomb
	tg_verb = TRUE

/datum/admin_verb/message_pda
	tg_verb = TRUE

/datum/admin_verb/law_panel
	tg_verb = TRUE

/datum/admin_verb/new_blackmarket_item
	tg_verb = TRUE

/datum/admin_verb/manage_sect
	tg_verb = TRUE

/datum/admin_verb/show_traitor_panel
	tg_verb = TRUE

/datum/admin_verb/call_shuttle
	tg_verb = TRUE

/datum/admin_verb/cancel_shuttle
	tg_verb = TRUE

/datum/admin_verb/change_shuttle_events
	tg_verb = TRUE

/datum/admin_verb/disable_shuttle
	tg_verb = TRUE

/datum/admin_verb/enable_shuttle
	tg_verb = TRUE

/datum/admin_verb/hostile_environment
	tg_verb = TRUE

/datum/admin_verb/shuttle_panel
	tg_verb = TRUE

#undef ADMIN_VERB_VISIBILITY_TG_VERBS
