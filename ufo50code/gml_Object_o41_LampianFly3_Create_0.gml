event_inherited();
ADDITIONAL_HEIGHT = 31;
faceDirection = LEFT;
autoLook = true;
dialogueColor = global.palette[13];
species = SPECIES_LAMPIAN;

if (global.mmObjUnder.absoluteY == 976)
{
    passiveText[0] = scrStringExt("lampian_fly3_p1", 0, DIALOGUE_LENGTH, 0);
    passiveText[1] = scrStringExt("lampian_fly3_p2", 0, DIALOGUE_LENGTH, 0);
    passiveText[2] = scrStringExt("lampian_fly3_p3", 0, DIALOGUE_LENGTH, 0);
}
else
{
    passiveText[0] = scrStringExt("lampian_fly3_p1alt", 0, DIALOGUE_LENGTH, 0);
    passiveText[1] = scrStringExt("lampian_fly3_p2alt", 0, DIALOGUE_LENGTH, 0);
}
