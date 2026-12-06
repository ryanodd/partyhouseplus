event_inherited();
ADDITIONAL_HEIGHT = 31;
faceDirection = LEFT;
autoLook = true;
dialogueColor = global.palette[13];
species = SPECIES_LAMPIAN;
hasRequestReward = true;
mustRequest = false;
requestEvent = EVENT_MADE_PILGRIMAGE;
requestText = scrStringExt("lampian_climb1_q1", 0, DIALOGUE_LENGTH, 0);
requestShortText = requestText;

if (verify(o41_Game) && o41_Game.eventTracker[EVENT_VISITED_LAMPTOPIA])
{
    completedText = scrStringExt("lampian_climb1_c1", 0, DIALOGUE_LENGTH, 0);
}
else
{
    completedText[0] = scrStringExt("lampian_climb1_c1b", 0, DIALOGUE_LENGTH, 0);
    completedText[1] = scrStringExt("lampian_climb1_c2b", 0, DIALOGUE_LENGTH, 0);
    completedText[2] = scrStringExt("lampian_climb1_c3b", 0, DIALOGUE_LENGTH, 0);
}

passiveText = completedText;
