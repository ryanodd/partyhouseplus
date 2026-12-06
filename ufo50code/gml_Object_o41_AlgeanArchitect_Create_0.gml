event_inherited();
ADDITIONAL_HEIGHT = 19;
faceDirection = LEFT;
autoLook = true;
dialogueColor = global.palette[12];
species = SPECIES_ALGAEAN;
hasRequestReward = true;
rewardRepeated = true;
requestText[0] = scrStringExt("algean_architect_q1", "*", DIALOGUE_LENGTH, 0);
requestText[1] = scrStringExt("algean_architect_q2", "*", DIALOGUE_LENGTH, 0);
requestShortText[0] = scrStringExt("algean_architect_q1", "*", DIALOGUE_LENGTH, 0);
requestShortText[1] = scrStringExt("algean_architect_q2", "*", DIALOGUE_LENGTH, 0);
requestObj = o41_StickyBlock;
rewardStars = 10;
rewardEvent = EVENT_ALGEAN_HOUSE_BUILT;
completedText[0] = scrStringExt("algean_architect_c1", string(rewardStars), DIALOGUE_LENGTH, 0);

if (verify(o41_Game) && o41_Game.eventTracker[EVENT_ALGEAN_HOUSE_BUILT] == 2)
{
    completedText[0] = scrString("algean_architect_c1_alt");
    rewardRepeated = false;
}

completedText[1] = scrStringExt("algean_architect_c2", string(rewardStars), DIALOGUE_LENGTH, 0);
passiveText[0] = scrStringExt("algean_architect_p1", "*", DIALOGUE_LENGTH, 0);
passiveText[1] = scrStringExt("algean_architect_p2", "*", DIALOGUE_LENGTH, 0);
