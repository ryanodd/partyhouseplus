event_inherited();
ADDITIONAL_HEIGHT = 31;
faceDirection = RIGHT;
autoLook = true;
dialogueColor = global.palette[3];
species = SPECIES_LAMPIAN;

if (global.mmObjUnder.absoluteY == 976)
    passiveText = scrStringExt("lampian_fly1_p1", 0, DIALOGUE_LENGTH, 0);
else
    passiveText = scrStringExt("lampian_fly1_p1alt", 0, DIALOGUE_LENGTH, 0);
