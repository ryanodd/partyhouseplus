event_inherited();
ADDITIONAL_HEIGHT = 19;
faceDirection = RIGHT;
autoLook = false;
biTalk = true;
dialogueColor = global.palette[12];
species = SPECIES_ALGAEAN;

if (global.mmObjUnder.absoluteY == 3064)
{
    passiveText[0] = scrStringExt("algean_pilot_p1", "*", DIALOGUE_LENGTH, 0);
    passiveText[1] = scrStringExt("algean_pilot_p2", "*", DIALOGUE_LENGTH, 0);
}
else
{
    passiveText[0] = scrStringExt("algean_pilot_p1alt", "*", DIALOGUE_LENGTH, 0);
    passiveText[1] = scrStringExt("algean_pilot_p2alt", "*", DIALOGUE_LENGTH, 0);
}
