if (!verify(o41_Game))
{
    instance_destroy();
    exit;
}

event_inherited();
ADDITIONAL_HEIGHT = 26;
dialogueColor = global.palette[12];
species = SPECIES_SPIDER;
faceDirection = LEFT;
autoLook = false;
mustRequest = false;
hasRequestReward = true;
requestScene = CUT_CLOCKKEEPER_1;
requestShortText = scrStringExt("clockkeeper_qs1", 0, DIALOGUE_LENGTH, 0);
requestEvent = EVENT_TALK_TO_PONGO;
completedText[0] = scrStringExt("clockkeeper_c1", 0, DIALOGUE_LENGTH, 0);
completedText[1] = scrStringExt("clockkeeper_c2", 0, DIALOGUE_LENGTH, 0);
completedText[2] = scrStringExt("clockkeeper_c3", 0, DIALOGUE_LENGTH, 0);
completedText[3] = scrStringExt("clockkeeper_c4", 0, DIALOGUE_LENGTH, 0);
completedText[4] = scrStringExt("clockkeeper_c5", 0, DIALOGUE_LENGTH, 0);
completedText[5] = scrStringExt("clockkeeper_c6", 0, DIALOGUE_LENGTH, 0);
completedText[6] = scrStringExt("clockkeeper_c7", o41_Game.CHERRY_GOAL, DIALOGUE_LENGTH, 0);
passiveText[0] = scrStringExt("clockkeeper_c5", 0, DIALOGUE_LENGTH, 0);
passiveText[1] = scrStringExt("clockkeeper_c6", 0, DIALOGUE_LENGTH, 0);
passiveText[2] = scrStringExt("clockkeeper_c7", o41_Game.CHERRY_GOAL, DIALOGUE_LENGTH, 0);
rewardEvent = EVENT_CHERRY_QUEST;
rewardEventReconcile = true;
