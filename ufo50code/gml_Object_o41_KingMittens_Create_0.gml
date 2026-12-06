if (!verify(o41_Game))
{
    instance_destroy();
    exit;
}

event_inherited();
dialogueColor = global.palette[6];
species = SPECIES_MITTENS;
ADDITIONAL_HEIGHT = 20;
faceDirection = LEFT;
autoLook = false;
hasRequestReward = true;
mustRequest = true;
requestScene = CUT_MEET_KING;
requestShortText = scrStringVal("cut_meet_king_qs", o41_Game.KING_PRICE);
requestStars = o41_Game.KING_PRICE;
rewardEvent = EVENT_PAID_KING;
completedScene = CUT_PAY_KING;
passiveText = scrString("cut_meet_king_p");
