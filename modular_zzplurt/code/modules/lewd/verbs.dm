/mob/living/carbon/human/safeword()
	. = ..()

	if(istype(loc, /obj/item/dogborg/sleeper))
		var/obj/item/dogborg/sleeper/this_sleeper = loc

		var/confirmation = alert(src, "You're currently in a dogborg sleeper. This is meant for escaping from preference-breaking or if your predator disconnects/AFKs only. You can also resist out naturally too.", "Attention!", "Confirm", "Cancel")
		if(!confirmation == "Confirm" || loc != this_sleeper)
			return
		// Ejecting the sleeper's occupant. There you go buddy cham pal friend bucko friend pal chum
		this_sleeper.go_out(src)
		message_admins("[src] 'OOC Escape'-d from a dogborg sleeper.")
		log_ooc("[src] 'OOC Escape'-d from a dogborg sleeper.")

GAME_VERB_DESC(/mob/living/carbon/human, toggle_fertility, "Toggle Fertility", "Toggle whether your character is fertile. While infertile, you cannot get pregnant or impregnate anyone.", "IC")
	if(IS_UNCONSCIOUS_OR_CRIT(src))
		to_chat(src, span_warning("You can't toggle your fertility right now..."))
		return
	if(CONFIG_GET(flag/disable_erp_preferences))
		to_chat(src, span_warning("ERP preferences are disabled on this server."))
		return
	var/datum/preferences/prefs = client?.prefs
	if(!prefs?.read_preference(/datum/preference/toggle/master_erp_preferences))
		to_chat(src, span_warning("Enable ERP preferences in character setup before toggling your fertility."))
		return
	var/currently_fertile = prefs.read_preference(/datum/preference/toggle/pregnancy/fertile)
	if(currently_fertile && has_status_effect(/datum/status_effect/pregnancy))
		var/choice = tgui_alert(src, "Turning off your fertility will end your current pregnancy. Are you sure?", "Toggle Fertility", list("Yes", "No"))
		if(choice != "Yes")
			return
	prefs.write_preference(GLOB.preference_entries[/datum/preference/toggle/pregnancy/fertile], !currently_fertile)
	prefs.save_character()
	if(currently_fertile)
		ADD_TRAIT(src, TRAIT_INFERTILE, FERTILITY_PREFERENCE_TRAIT)
		to_chat(src, span_notice("You feel your body shut down its reproductive functions. You are now infertile."))
	else
		REMOVE_TRAIT(src, TRAIT_INFERTILE, FERTILITY_PREFERENCE_TRAIT)
		to_chat(src, span_notice("You feel your body stir back to life. You are fertile again."))
