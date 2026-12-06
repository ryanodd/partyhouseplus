event_inherited();
seed += 2;
requestGivenMemory = seed;
completedMemory = seed + 1;
ADDITIONAL_HEIGHT = 26;
dialogueColor = global.palette[12];
species = SPECIES_SPIDER;
faceDirection = RIGHT;
autoLook = false;
hasRequestReward = false;
completedText[0] = scrStringExt("cut_engineer2_c1", 0, DIALOGUE_LENGTH, 0);
completedText[1] = scrStringExt("cut_engineer2_c2", 0, DIALOGUE_LENGTH, 0);
completedText[2] = scrStringExt("cut_engineer2_c3", 0, DIALOGUE_LENGTH, 0);
completedText[3] = scrStringExt("cut_engineer2_c4", 0, DIALOGUE_LENGTH, 0);
completedText[4] = scrStringExt("cut_engineer2_c5", 0, DIALOGUE_LENGTH, 0);
completedText[5] = scrStringExt("cut_engineer2_c6", 0, DIALOGUE_LENGTH, 0);
passiveText[0] = scrStringExt("cut_engineer2_c2", 0, DIALOGUE_LENGTH, 0);
passiveText[1] = scrStringExt("cut_engineer2_c4", 0, DIALOGUE_LENGTH, 0);
passiveText[2] = scrStringExt("cut_engineer2_c5", 0, DIALOGUE_LENGTH, 0);
rewardEvent = EVENT_GOT_PASSWORD;

if (!verify(o41_Game))
    exit;

if (o41_Game.eventTracker[EVENT_MET_KING] && !o41_Game.eventTracker[EVENT_FIGHT_GEARFACE])
{
    rewardEvent = false;
    completedText = false;
    completedText[0] = scrStringExt("cut_engineer2_c1_alt", 0, DIALOGUE_LENGTH, 0);
    completedText[1] = scrStringExt("cut_engineer2_c2_alt", 0, DIALOGUE_LENGTH, 0);
    completedText[2] = scrStringExt("cut_engineer2_c3_alt", 0, DIALOGUE_LENGTH, 0);
    completedText[3] = scrStringExt("cut_engineer2_c4_alt", 0, DIALOGUE_LENGTH, 0);
    rewardRepeated = true;
}
