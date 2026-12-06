function scr41_GetZone()
{
    if (!verify(o41_Game))
        return 0;
    
    ZONE_UNDEFINED = 0;
    ZONE_SHELF = 1;
    ZONE_UPPER_BOOKCASE = 2;
    ZONE_LOWER_BOOKCASE = 3;
    ZONE_WEST_CARPET = 4;
    ZONE_EAST_CARPET = 5;
    ZONE_LEFT_POT = 6;
    ZONE_RIGHT_POT = 7;
    ZONE_CLOCK = 8;
    ZONE_WEST_LAMP = 9;
    ZONE_EAST_LAMP = 10;
    ZONE_DOORKNOB = 11;
    ZONE_MOLD = 12;
    ZONE_POT_OUTSIDE = 13;
    ZONE_SNOW_GLOBE = 14;
    var zone = ZONE_UNDEFINED;
    
    if (scr41_InAtom(1, 1) || scr41_InAtom(2, 1) || scr41_InAtom(2, 0))
    {
        if (o41_Game.smallY == 1619 && o41_Game.smallX >= 2264 && o41_Game.smallX <= 2392)
            zone = ZONE_MOLD;
        else
            zone = ZONE_SHELF;
    }
    else if (scr41_InAtom(4, 1) || scr41_InAtom(5, 1) || scr41_InAtom(4, 2) || scr41_InAtom(5, 2))
    {
        zone = ZONE_UPPER_BOOKCASE;
    }
    else if ((scr41_InAtom(4, 3) || scr41_InAtom(5, 3) || scr41_InAtom(4, 4) || scr41_InAtom(5, 4)) && o41_Game.smallY != 3923)
    {
        zone = ZONE_LOWER_BOOKCASE;
        
        if (o41_Game.smallX >= 3392 && o41_Game.smallX < 3744 && o41_Game.smallY >= 3344 && o41_Game.smallY < 3744)
            zone = ZONE_SNOW_GLOBE;
    }
    else if ((scr41_InAtom(0, 4) || scr41_InAtom(2, 4)) && o41_Game.smallY != 3923)
    {
        zone = ZONE_POT_OUTSIDE;
    }
    else if (scr41_InAtom(0, 4) || scr41_InAtom(1, 4) || scr41_InAtom(2, 4) || scr41_InAtom(3, 4))
    {
        zone = ZONE_WEST_CARPET;
    }
    else if (scr41_InAtom(6, 4) || scr41_InAtom(7, 4) || scr41_InAtom(4, 4) || scr41_InAtom(5, 4))
    {
        zone = ZONE_EAST_CARPET;
    }
    else if (scr41_InAtom(3, 0))
    {
        zone = ZONE_CLOCK;
    }
    else if (scr41_InAtom(6, 1))
    {
        if (o41_Game.smallX < 5088)
            zone = ZONE_WEST_LAMP;
        else
            zone = ZONE_EAST_LAMP;
    }
    else if (scr41_InAtom(0, 3) && room != rm41_SmallWirePath && room != rm41_SmallDrop)
    {
        zone = ZONE_LEFT_POT;
    }
    else if (scr41_InAtom(2, 3) && room != rm41_SmallWirePath && room != rm41_SmallDrop)
    {
        zone = ZONE_RIGHT_POT;
    }
    else if (scr41_InAtom(7, 3))
    {
        zone = ZONE_DOORKNOB;
    }
    
    return zone;
}
