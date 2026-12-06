function scr41_GetRegionalPickup(arg0)
{
    var zone = scr41_GetZone();
    var roll = arg0;
    
    if (global.mmObjUnder.type == o41_SporeBlock)
    {
        if (roll <= 50)
            return -4;
        else
            return o41_PoisonBlock;
    }
    else if (global.mmObjUnder.type == o41_SmallDust)
    {
        return o41_MicroDust;
    }
    else if (o41_Game.interior == rm41_SmallDustVillage)
    {
        return o41_MicroDust;
    }
    else if (global.mmObjUnder.type == o41_Invincibeetle)
    {
        return o41_SturdyBlock;
    }
    else if (global.mmObjUnder.type == o41_Tank)
    {
        return o41_BlockerBlock;
    }
    else if (zone == ZONE_EAST_CARPET || zone == ZONE_WEST_CARPET)
    {
        return -4;
    }
    else if (zone == ZONE_LEFT_POT)
    {
        return -4;
    }
    else if (zone == ZONE_RIGHT_POT)
    {
        return -4;
    }
    else if (zone == ZONE_LOWER_BOOKCASE || zone == ZONE_SNOW_GLOBE)
    {
        return -4;
    }
    else if (zone == ZONE_UPPER_BOOKCASE)
    {
        return -4;
    }
    else if (zone == ZONE_CLOCK)
    {
        if (roll <= 80)
            return -4;
        else
            return o41_TimeBlock;
    }
    else if (zone == ZONE_WEST_LAMP)
    {
        return -4;
    }
    else if (zone == ZONE_EAST_LAMP)
    {
        return -4;
    }
    else if (zone == ZONE_SHELF)
    {
        return -4;
    }
    else if (zone == ZONE_DOORKNOB)
    {
        return -4;
    }
    else if (zone == ZONE_MOLD)
    {
        return o41_PoisonBlock;
    }
    else
    {
        return -4;
    }
}
