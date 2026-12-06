event_inherited();

if (!verify(o41_Game))
    exit;

ADDITIONAL_HEIGHT = 19;
dialogueColor = global.palette[6];
hasRequestReward = true;
mustRequest = false;

if (!o41_Game.eventTracker[EVENT_KING_EXPAND])
{
    requestText[0] = scrStringExt("cut_dust_bunny_7_q1", 0, DIALOGUE_LENGTH, 0);
    requestText[1] = scrStringExt("cut_dust_bunny_7_q2", 0, DIALOGUE_LENGTH, 0);
}
else
{
    requestText[0] = scrStringExt("cut_dust_bunny_7_q1alt", 0, DIALOGUE_LENGTH, 0);
    requestText[1] = scrStringExt("cut_dust_bunny_7_q2alt", 0, DIALOGUE_LENGTH, 0);
}

requestShortText = requestText;
requestEvent = EVENT_REMOVED_MITES;

if (!o41_Game.eventTracker[EVENT_KING_EXPAND])
{
    completedText[0] = scrStringExt("cut_dust_bunny_7_c1", 0, DIALOGUE_LENGTH, 0);
    completedText[1] = scrStringExt("cut_dust_bunny_7_c2", 0, DIALOGUE_LENGTH, 0);
}
else
{
    completedText[0] = scrStringExt("cut_dust_bunny_7_c1alt", 0, DIALOGUE_LENGTH, 0);
    completedText[1] = scrStringExt("cut_dust_bunny_7_c2alt", 0, DIALOGUE_LENGTH, 0);
}

passiveText = completedText;
