event_inherited();
ADDITIONAL_HEIGHT = 23;
faceDirection = RIGHT;
autoLook = false;
biTalk = true;
dialogueColor = global.palette[2];
species = SPECIES_TERMITE;
hasRequestReward = true;
mustRequest = false;
requestScene = false;
requestText[0] = scrStringExt("cut_digger_2_q1", 0, DIALOGUE_LENGTH, 0);
requestShortText[0] = scrStringExt("cut_digger_2_q1", 0, DIALOGUE_LENGTH, 0);
requestEvent = EVENT_EGG_RETURN;
completedText[0] = scrStringExt("cut_digger_2_c1", 0, DIALOGUE_LENGTH, 0);
completedText[1] = scrStringExt("cut_digger_2_c2", 0, DIALOGUE_LENGTH, 0);

if (global.mmUpgrades[UP_CHITIN] == 0)
    passiveText = scrStringExt("cut_digger_2_p", 0, DIALOGUE_LENGTH, 0);
else
    passiveText = scrStringExt("cut_digger_2_p_alt", 0, DIALOGUE_LENGTH, 0);

rewardEvent = EVENT_OPENED_COCKROACH_DOOR;
rewardEventReconcile = true;
