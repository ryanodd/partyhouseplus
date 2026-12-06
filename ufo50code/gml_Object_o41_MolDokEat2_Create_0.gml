event_inherited();
ADDITIONAL_HEIGHT = 27;
faceDirection = RIGHT;
autoTalk = false;
autoLook = false;
biTalk = true;
dialogueColor = global.palette[11];
species = SPECIES_MOLDOK;
hasRequestReward = true;
mustRequest = false;
requestObj = o41_Enemy8Egg;

if (global.mmHPmax < 10)
    rewardObj = o41_HPUpgrade;
else if (global.mmThrowPower < 8)
    rewardObj = o41_ThrowUpgrade;
else
    rewardObj = o41_StarSmall;

rewardObjX = 1248;
rewardObjY = 368;
requestText = scrStringExt("moldok_eat2_q1", "*", DIALOGUE_LENGTH, 0);
requestShortText = requestText;
completedText = scrStringExt("moldok_eat2_c1", "*", DIALOGUE_LENGTH, 0);
passiveText = completedText;
