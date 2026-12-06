event_inherited();
ADDITIONAL_HEIGHT = 19;
faceDirection = RIGHT;
autoTalk = false;
autoLook = true;
dialogueColor = global.palette[12];
species = SPECIES_ALGAEAN;
hasRequestReward = true;
requestEvent = EVENT_STOPPED_WAR;
rewardStars = 50;
requestText[0] = scrStringExt("beldor_peacemaker_q1", "*", DIALOGUE_LENGTH, 0);
requestText[1] = scrStringExt("beldor_peacemaker_q2", "*", DIALOGUE_LENGTH, 0);
requestText[2] = scrStringExt("beldor_peacemaker_q3", "*", DIALOGUE_LENGTH, 0);
requestText[3] = scrStringExt("beldor_peacemaker_q4", "*", DIALOGUE_LENGTH, 0);
requestText[4] = scrStringExt("beldor_peacemaker_q5", "*", DIALOGUE_LENGTH, 0);
requestText[5] = scrStringExt("beldor_peacemaker_q6", "*", DIALOGUE_LENGTH, 0);

if (global.mmObj.type == o41_QueensCrate || global.mmStoreObj[0].type == o41_QueensCrate || global.mmStoreObj[1].type == o41_QueensCrate)
{
    requestShortText[0] = scrStringExt("beldor_peacemaker_qs1alt", "*", DIALOGUE_LENGTH, 0);
    requestShortText[1] = scrStringExt("beldor_peacemaker_qs2alt", "*", DIALOGUE_LENGTH, 0);
}
else
{
    requestShortText[0] = scrStringExt("beldor_peacemaker_qs1", "*", DIALOGUE_LENGTH, 0);
    requestShortText[1] = scrStringExt("beldor_peacemaker_qs2", "*", DIALOGUE_LENGTH, 0);
}

completedText[0] = scrStringExt("beldor_peacemaker_c1", "*", DIALOGUE_LENGTH, 0);
completedText[1] = scrStringExt("beldor_peacemaker_c2", "*", DIALOGUE_LENGTH, 0);
passiveText[0] = scrStringExt("beldor_peacemaker_p1", "*", DIALOGUE_LENGTH, 0);
passiveText[1] = scrStringExt("beldor_peacemaker_p2", "*", DIALOGUE_LENGTH, 0);
