event_inherited();
ADDITIONAL_HEIGHT = 27;
faceDirection = RIGHT;
autoTalk = false;
autoLook = false;
biTalk = true;
dialogueColor = global.palette[7];
species = SPECIES_MOLDOK;
hasRequestReward = true;
mustRequest = false;
requestObj = o41_MoldSeed;
rewardEvent = EVENT_PLANT_TREE;

if (global.mmThrowPower < 8)
    rewardObj = o41_ThrowUpgrade;
else if (global.mmHPmax < 10)
    rewardObj = o41_HPUpgradeHalf;
else
    rewardObj = o41_StarSmall;

rewardObjX = 1536;
rewardObjY = 464;
requestText[0] = scrStringExt("moldok_farmer_q1", "*", DIALOGUE_LENGTH, 0);
requestText[1] = scrStringExt("moldok_farmer_q2", "*", DIALOGUE_LENGTH, 0);
requestShortText = requestText;
completedText = scrStringExt("moldok_farmer_c1", "*", DIALOGUE_LENGTH, 0);
passiveText = scrStringExt("moldok_farmer_p1", "*", DIALOGUE_LENGTH, 0);
