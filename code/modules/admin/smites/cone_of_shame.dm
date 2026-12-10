/// Fits the target with a cone of shame, like the ones vets put on dogs
/datum/smite/cone_of_shame
	name = "Cone of Shame"

/datum/smite/cone_of_shame/effect(client/user, mob/living/target)
	. = ..()
	if(!ishuman(target))
		to_chat(user, span_warning("This must be used on a human mob."), confidential = TRUE)
		return
	var/mob/living/carbon/human/victim = target
	var/obj/item/current_hat = victim.get_item_by_slot(ITEM_SLOT_HEAD)
	if(istype(current_hat) && !victim.dropItemToGround(current_hat))
		to_chat(user, span_warning("[victim]'s [current_hat.name] won't come off!"), confidential = TRUE)
		return
	var/obj/item/clothing/head/cone/cone_of_shame/cone = new(victim)
	if(!victim.equip_to_slot_if_possible(cone, ITEM_SLOT_HEAD, qdel_on_fail = TRUE, disable_warning = TRUE))
		to_chat(user, span_warning("The cone of shame could not be fitted onto [victim]!"), confidential = TRUE)
		return
	playsound(victim, 'sound/items/handling/materials/plastic_pick_up.ogg', 50, TRUE)
	victim.visible_message(
		span_warning("A cone of shame is fitted onto [victim]'s head!"),
		span_userdanger("A vet cone is fitted around your head. You've been a very bad dog."),
	)
