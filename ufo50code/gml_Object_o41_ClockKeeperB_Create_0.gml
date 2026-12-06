if (!verify(o41_Game))
{
    instance_destroy();
    exit;
}

event_inherited();
seed += 2;
requestGivenMemory = seed;
completedMemory = seed + 1;
ADDITIONAL_HEIGHT = 26;
dialogueColor = global.palette[12];
species = SPECIES_SPIDER;
faceDirection = LEFT;
autoLook = false;
mustRequest = false;
hasRequestReward = true;
requestText[0] = scrStringExt("clockkeeper_c5", 0, DIALOGUE_LENGTH, 0);
requestText[1] = scrStringExt("clockkeeper_c6", 0, DIALOGUE_LENGTH, 0);
requestText[2] = scrStringExt("clockkeeper_c7", o41_Game.CHERRY_GOAL, DIALOGUE_LENGTH, 0);
requestShortText = requestText;
requestStars = o41_Game.CHERRY_GOAL;
completedScene = CUT_CLOCKKEEPER_2;
passiveText = "";
rewardRepeated = true;
