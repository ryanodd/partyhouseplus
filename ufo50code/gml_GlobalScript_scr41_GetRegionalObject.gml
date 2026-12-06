function scr41_GetRegionalObject()
{
    var zone = scr41_GetZone();
    
    if (o41_Game.interior == rm41_SmallDrop)
    {
        return o41_PlasmageEnemy;
    }
    else if (o41_Game.interior == rm41_SmallDoorknob)
    {
        scr41_SetMicroSeed(23);
        return scrChoose(o41_PlasmoidFighter, o41_PlasmageEnemy);
    }
    else if (zone == ZONE_POT_OUTSIDE)
    {
        return o41_ExplodingBlock;
    }
    else if (zone == ZONE_EAST_CARPET || zone == ZONE_WEST_CARPET)
    {
        scr41_SetMicroSeed(23);
        return scrChoose(o41_EnemyHexan, o41_HexanBaby);
    }
    else if (zone == ZONE_LEFT_POT)
    {
        scr41_SetMicroSeed(23);
        var choice = scrChoose(o41_BigBubble, o41_StickyBlock);
        
        if (o41_Game.microInterior)
            choice = o41_StickyBlock;
        
        return choice;
    }
    else if (zone == ZONE_RIGHT_POT)
    {
        scr41_SetMicroSeed(23);
        var choice = scrChoose(o41_GuardTower, o41_StickyBlock);
        
        if (o41_Game.microInterior)
            choice = o41_StickyBlock;
        
        return choice;
    }
    else if (zone == ZONE_LOWER_BOOKCASE || zone == ZONE_SNOW_GLOBE)
    {
        scr41_SetMicroSeed(23);
        var choice = scrChoose(o41_MoldWeedTree, o41_MoldWeedTree, o41_MoldWeedTree, o41_MoldokEye, o41_MoldokEye, o41_MoldokEyeRare);
        
        if (o41_Game.eventTracker[EVENT_RETURN_EYE] && choice == o41_MoldokEyeRare)
            choice = o41_MoldokEye;
        
        return choice;
    }
    else if (zone == ZONE_UPPER_BOOKCASE)
    {
        scr41_SetMicroSeed(23);
        var choice = scrChoose(o41_MoldWeedTree, o41_MoldWeedTree, o41_MoldWeedTree, o41_MoldokEye, o41_MoldokEye, o41_MoldokEyeRare);
        
        if (o41_Game.eventTracker[EVENT_RETURN_EYE] && choice == o41_MoldokEyeRare)
            choice = o41_MoldokEye;
        
        return choice;
    }
    else if (zone == ZONE_CLOCK)
    {
        return o41_TimeBlock;
    }
    else if (zone == ZONE_WEST_LAMP || zone == ZONE_EAST_LAMP)
    {
        scr41_SetMicroSeed(23);
        return scrChoose(o41_LampianStatue);
    }
    else if (zone == ZONE_SHELF)
    {
        scr41_SetMicroSeed(23);
        return scrChoose(o41_LampianStatue, o41_Enemy3Lampian);
    }
    else if (zone == ZONE_DOORKNOB)
    {
        return o41_PlasmoidFighter;
    }
    else if (zone == ZONE_MOLD)
    {
        scr41_SetMicroSeed(23);
        return scrChoose(o41_MoldokEye);
    }
    
    return o41_HeartBlock;
}
