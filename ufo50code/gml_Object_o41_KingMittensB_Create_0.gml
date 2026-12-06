if (!verify(o41_Game))
{
    instance_destroy();
    exit;
}

event_inherited();
seed += 2;
requestGivenMemory = seed;
completedMemory = seed + 1;
dialogueColor = global.palette[6];
species = SPECIES_MITTENS;
ADDITIONAL_HEIGHT = 20;
faceDirection = LEFT;
autoLook = false;
hasRequestReward = true;
mustRequest = false;
requestScene = CUT_KING_RELENTS;
requestShortText = "";
requestEvent = EVENT_DOOR_OPENED;
completedScene = CUT_KING_RELENTS_AGAIN;
rewardRepeated = true;

if (o41_Game.eventTracker[EVENT_EARNED_GOLD])
{
    completedScene = false;
    completedText[0] = scrStringExt("king_fed_up", "*", DIALOGUE_LENGTH, 0);
    passiveText[0] = scrStringExt("king_fed_up", "*", DIALOGUE_LENGTH, 0);
    rewardRepeated = false;
}
