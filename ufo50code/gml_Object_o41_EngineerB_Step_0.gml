event_inherited();

if (!verify(o41_Game))
    exit;

if (!o41_Game.eventTracker[EVENT_BEAT_GEARFACE])
{
    passiveText = false;
    passiveText[0] = scrStringExt("cut_engineer2_c2", 0, DIALOGUE_LENGTH, 0);
    passiveText[1] = scrStringExt("cut_engineer2_c4", 0, DIALOGUE_LENGTH, 0);
    passiveText[2] = scrStringExt("cut_engineer2_c5", 0, DIALOGUE_LENGTH, 0);
}
else
{
    passiveText = false;
    passiveText[0] = scrStringExt("cut_engineer2_p1", 0, DIALOGUE_LENGTH, 0);
}
