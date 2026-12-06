if (!verify(o41_Game))
    exit;

event_inherited();
ADDITIONAL_HEIGHT = 20;
dialogueColor = global.palette[4];
species = SPECIES_HUMAN;
faceDirection = LEFT;
autoLook = false;
hasRequestReward = true;
requestScene = CUT_OLD_LADY_CHAT_1;
requestShortText = scrStringExt("cut_old_lady_chat_qs", o41_Game.ELEANOR_PRICE, DIALOGUE_LENGTH, 0);
requestStars = o41_Game.ELEANOR_PRICE;
completedScene = CUT_OLD_LADY_CHAT_2;
passiveText = scrStringExt("cut_old_lady_chat_p", 0, DIALOGUE_LENGTH, 0);
rewardObj = o41_UpgradeGlove;
rewardObjX = 160;
rewardObjY = 144;
rewardEvent = EVENT_ELEANOR_HINT;

if (!verify(o41_Game))
    exit;

if (o41_Game.eventTracker[EVENT_ELEANOR_HINT] && !global.mmUpgrades[UP_PICKUPSPEED])
{
    var rwd = instance_create(rewardObjX, rewardObjY, rewardObj);
    scrJPlat_ObjectExitWall(rwd, 1);
}
