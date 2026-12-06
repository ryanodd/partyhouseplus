event_inherited();
depth = 27;
zone = scr41_GetZone();
scr41_SetMicroSeed(19);
faceDirection = scrChoose(LEFT, RIGHT);

if (zone == ZONE_WEST_CARPET || zone == ZONE_EAST_CARPET)
{
    var appearanceRoll = scrIRandomRange(1, 3);
    
    if (appearanceRoll == 1)
    {
        dialogueColor = global.palette[12];
        species = SPECIES_HEXAN;
        sprite_index = s41_NPCHexan;
        ADDITIONAL_HEIGHT = 28;
    }
    
    if (appearanceRoll == 2)
    {
        dialogueColor = global.palette[13];
        species = SPECIES_HEXAN;
        sprite_index = s41_NPCHexan2;
        ADDITIONAL_HEIGHT = 28;
    }
    
    if (appearanceRoll == 3)
    {
        dialogueColor = global.palette[3];
        species = SPECIES_HEXAN;
        sprite_index = s41_NPCHexan3;
        ADDITIONAL_HEIGHT = 28;
    }
    
    if (!o41_Game.eventTracker[EVENT_HEXAN_FIRST_MEET])
    {
        completedScene = CUT_HEXAN_FIRST_MEET;
        passiveText = scrStringExt("hexan_random_1", 0, DIALOGUE_LENGTH, 0);
        rewardEvent = EVENT_HEXAN_FIRST_MEET;
    }
    else
    {
        o41_Game.hexanDialogue = scr41_GenerateNomadDialogue(25, "hexan_random_", o41_Game.hexanDialogue);
    }
}
else if (zone == ZONE_LEFT_POT)
{
    var appearanceRoll = scrIRandomRange(1, 2);
    
    if (appearanceRoll == 1)
    {
        sprite_index = s41_Algaean;
        dialogueColor = global.palette[12];
        species = SPECIES_ALGAEAN;
        ADDITIONAL_HEIGHT = 27;
    }
    
    if (appearanceRoll == 2)
    {
        sprite_index = s41_Algaean2;
        dialogueColor = global.palette[12];
        species = SPECIES_ALGAEAN;
        ADDITIONAL_HEIGHT = 19;
    }
    
    if (!o41_Game.eventTracker[EVENT_ALGEAN_FIRST_MEET])
    {
        completedScene = CUT_ALGEAN_FIRST_MEET;
        passiveText = scrStringExt("algean_random_1", 0, DIALOGUE_LENGTH, 0);
        rewardEvent = EVENT_ALGEAN_FIRST_MEET;
    }
    else
    {
        o41_Game.algeanDialogue = scr41_GenerateNomadDialogue(10, "algean_random_", o41_Game.algeanDialogue);
    }
}
else if (zone == ZONE_RIGHT_POT)
{
    sprite_index = s41_AlgeanKnight;
    dialogueColor = global.palette[12];
    species = SPECIES_ALGAEAN;
    ADDITIONAL_HEIGHT = 27;
    biTalk = true;
    autoLook = false;
    
    if (!o41_Game.eventTracker[EVENT_BELDOR_FIRST_MEET])
    {
        completedScene = CUT_BELDOR_FIRST_MEET;
        passiveText = scrStringExt("beldor_random_1", 0, DIALOGUE_LENGTH, 0);
        rewardEvent = EVENT_BELDOR_FIRST_MEET;
    }
    else
    {
        o41_Game.beldorDialogue = scr41_GenerateNomadDialogue(11, "beldor_random_", o41_Game.beldorDialogue);
    }
}
else if (zone == ZONE_UPPER_BOOKCASE || zone == ZONE_LOWER_BOOKCASE || zone == ZONE_MOLD || zone == ZONE_SNOW_GLOBE)
{
    var appearanceRoll = scrIRandomRange(1, 3);
    
    if (appearanceRoll == 1)
    {
        sprite_index = s41_Moldok;
        dialogueColor = global.palette[7];
        species = SPECIES_MOLDOK;
        ADDITIONAL_HEIGHT = 27;
        biTalk = true;
        autoLook = false;
    }
    
    if (appearanceRoll == 2)
    {
        sprite_index = s41_Moldok2;
        dialogueColor = global.palette[11];
        species = SPECIES_MOLDOK;
        ADDITIONAL_HEIGHT = 27;
        biTalk = true;
        autoLook = false;
    }
    
    if (appearanceRoll == 3)
    {
        sprite_index = s41_Moldok4;
        dialogueColor = global.palette[19];
        species = SPECIES_MOLDOK;
        ADDITIONAL_HEIGHT = 19;
        biTalk = true;
        autoLook = false;
    }
    
    if (!o41_Game.eventTracker[EVENT_MOLDOK_FIRST_MEET])
    {
        completedScene = CUT_MOLDOK_FIRST_MEET;
        passiveText = scrStringExt("moldok_random_1", 0, DIALOGUE_LENGTH, 0);
        rewardEvent = EVENT_MOLDOK_FIRST_MEET;
    }
    else
    {
        o41_Game.moldokDialogue = scr41_GenerateNomadDialogue(15, "moldok_random_", o41_Game.moldokDialogue);
    }
}
else if (zone == ZONE_SHELF)
{
    var appearanceRoll = scrIRandomRange(1, 2);
    
    if (appearanceRoll == 1)
    {
        sprite_index = s41_LampianShade;
        dialogueColor = global.palette[3];
        species = SPECIES_LAMPIAN;
        ADDITIONAL_HEIGHT = 31;
    }
    
    if (appearanceRoll == 2)
    {
        sprite_index = s41_LampianShade2;
        dialogueColor = global.palette[13];
        species = SPECIES_LAMPIAN;
        ADDITIONAL_HEIGHT = 31;
    }
    
    if (!o41_Game.eventTracker[EVENT_LAMPIAN_FIRST_MEET])
    {
        completedScene = CUT_LAMPIAN_FIRST_MEET;
        passiveText = scrStringExt("lampian_random_1", 0, DIALOGUE_LENGTH, 0);
        rewardEvent = EVENT_LAMPIAN_FIRST_MEET;
    }
    else
    {
        o41_Game.lampianDialogue = scr41_GenerateNomadDialogue(15, "lampian_random_", o41_Game.lampianDialogue);
    }
}
else if (zone == ZONE_WEST_LAMP)
{
    var appearanceRoll = scrIRandomRange(1, 2);
    
    if (appearanceRoll == 1)
    {
        sprite_index = s41_LampianShade;
        dialogueColor = global.palette[3];
        species = SPECIES_LAMPIAN;
        ADDITIONAL_HEIGHT = 31;
    }
    
    if (appearanceRoll == 2)
    {
        sprite_index = s41_LampianShade2;
        dialogueColor = global.palette[13];
        species = SPECIES_LAMPIAN;
        ADDITIONAL_HEIGHT = 31;
    }
    
    faceDirection = RIGHT;
    var dialogueNum;
    
    if (o41_Game.smallX == 4712)
    {
        dialogueNum = 0;
    }
    else if (o41_Game.smallX == 4744)
    {
        dialogueNum = 1;
    }
    else if (o41_Game.smallX == 4792)
    {
        dialogueNum = 2;
    }
    else if (o41_Game.smallX == 4840)
    {
        dialogueNum = 3;
    }
    else if (o41_Game.smallX == 4888)
    {
        dialogueNum = 4;
    }
    else if (o41_Game.smallX == 4936)
    {
        dialogueNum = 5;
    }
    else if (o41_Game.smallX == 4984)
    {
        dialogueNum = 6;
    }
    else
    {
        instance_destroy();
        exit;
    }
    
    passiveText = scrStringExt("lampian_pilgrim_" + string(dialogueNum), 0, DIALOGUE_LENGTH, 0);
}
else if (zone == ZONE_DOORKNOB)
{
    var appearanceRoll = scrIRandomRange(1, 2);
    
    if (appearanceRoll == 1)
    {
        sprite_index = s41_Plasmoid;
        dialogueColor = global.palette[4];
        species = SPECIES_PLASMOID;
        ADDITIONAL_HEIGHT = 23;
    }
    
    if (appearanceRoll == 2)
    {
        sprite_index = s41_Plasmoid2;
        dialogueColor = global.palette[14];
        species = SPECIES_PLASMOID;
        ADDITIONAL_HEIGHT = 23;
    }
    
    if (!o41_Game.interior)
    {
        passiveText[0] = scrStringExt("plasmoid_nomad_a1", 0, DIALOGUE_LENGTH, 0);
        passiveText[1] = scrStringExt("plasmoid_nomad_a2", 0, DIALOGUE_LENGTH, 0);
    }
    else
    {
        passiveText[0] = scrStringExt("plasmoid_nomad_b1", 0, DIALOGUE_LENGTH, 0);
        passiveText[1] = scrStringExt("plasmoid_nomad_b2", 0, DIALOGUE_LENGTH, 0);
    }
}
else
{
    instance_destroy();
}
