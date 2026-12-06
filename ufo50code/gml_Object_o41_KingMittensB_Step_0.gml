event_inherited();

if (global.mmObj.type != o41_CatFood)
{
    hasRequestReward = true;
    mustRequest = false;
    requestScene = CUT_KING_RELENTS;
    requestShortText = "";
    requestEvent = EVENT_DOOR_OPENED;
    completedScene = CUT_KING_RELENTS_AGAIN;
    rewardRepeated = true;
}
else
{
    hasRequestReward = false;
    completedScene = false;
    completedText[0] = scrString("king_reject_food");
    passiveText[0] = scrString("king_reject_food");
}
