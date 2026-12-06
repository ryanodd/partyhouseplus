event_inherited();
ADDITIONAL_HEIGHT = 25;
faceDirection = RIGHT;
autoLook = false;
dialogueColor = global.palette[2];
species = SPECIES_HUMAN;
hasRequestReward = true;
requestScene = CUT_WILLIAM_CHAT_1;
requestShortText[0] = scrStringExt("william_chat_qs1", "*", DIALOGUE_LENGTH, 0);
requestShortText[1] = scrStringExt("william_chat_qs2", "*", DIALOGUE_LENGTH, 0);
requestObj = o41_TeaKettle;
completedScene = CUT_WILLIAM_CHAT_2;
passiveText[0] = scrStringExt("william_chat_p1", "*", DIALOGUE_LENGTH, 0);
passiveText[1] = scrStringExt("william_chat_p2", "*", DIALOGUE_LENGTH, 0);
rewardObj = o41_UpgradeShrink;
rewardObjX = 224;
rewardObjY = 144;
rewardEvent = EVENT_WILLIAM_HINT;

if (!verify(o41_Game))
    exit;

if (o41_Game.eventTracker[EVENT_WILLIAM_HINT] && !global.mmUpgrades[UP_SUPERSHRINK])
{
    var rwd = instance_create(rewardObjX, rewardObjY, rewardObj);
    scrJPlat_ObjectExitWall(rwd, 1);
}
