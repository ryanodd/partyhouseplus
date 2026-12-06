event_inherited();
ADDITIONAL_HEIGHT = 19;
faceDirection = LEFT;
autoLook = false;
dialogueColor = global.palette[12];
species = SPECIES_ALGAEAN;
hasRequestReward = true;
mustRequest = false;
requestObj = o41_LoveLetter;
rewardObj = o41_LoveLetter2;
rewardObjX = 1328;
rewardObjY = 336;
rewardEvent = EVENT_DELIVERED_LETTER;
requestText[0] = scrStringExt("algean12_q1", "*", DIALOGUE_LENGTH, 0);
requestText[1] = scrStringExt("algean12_q2", "*", DIALOGUE_LENGTH, 0);
requestText[2] = scrStringExt("algean12_q3", "*", DIALOGUE_LENGTH, 0);
requestShortText[0] = scrStringExt("algean12_qs1", "*", DIALOGUE_LENGTH, 0);
completedText[0] = scrStringExt("algean12_c1", "*", DIALOGUE_LENGTH, 0);
completedText[1] = scrStringExt("algean12_c2", "*", DIALOGUE_LENGTH, 0);
completedText[2] = scrStringExt("algean12_c3", "*", DIALOGUE_LENGTH, 0);
completedText[3] = scrStringExt("algean12_c4", "*", DIALOGUE_LENGTH, 0);
passiveText[0] = scrStringExt("algean12_p1", "*", DIALOGUE_LENGTH, 0);

if (verify(o41_Game))
{
    if (o41_Game.eventTracker[EVENT_DELIVERED_LETTER])
        instance_create(rewardObjX, rewardObjY, rewardObj);
}
