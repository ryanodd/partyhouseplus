function scr41_IntGetDestination()
{
    if (scr41_InAtom(0, 2))
        return rm41_SmallHoneycomb;
    
    if (scr41_InAtom(0, 3))
        return rm41_SmallHouse2;
    
    if (scr41_InAtom(0, 4))
        return rm41_AntNest;
    
    if (scr41_InAtom(1, 1))
        return rm41_SmallDrop;
    
    if (scr41_InAtom(1, 3))
        return rm41_SmallDrop;
    
    if (scr41_InAtom(1, 4))
        return rm41_SmallWirePath;
    
    if (scr41_InAtom(2, 0))
        return rm41_SmallPathToClock;
    
    if (scr41_InAtom(2, 4))
        return rm41_SmallFlowerPot;
    
    if (scr41_InAtom(3, 0))
        return rm41_SmallClock;
    
    if (scr41_InAtom(3, 2))
        return rm41_SmallDrop;
    
    if (scr41_InAtom(3, 3))
        return rm41_SmallDrop;
    
    if (scr41_InAtom(3, 4))
        return rm41_SmallDustVillage;
    
    if (scr41_InAtom(4, 1))
    {
        if (verify(o41_Mini))
        {
            if (o41_Mini.y > 1168)
                return rm41_Book2Interior;
            else
                return rm41_SmallPathToClock;
        }
    }
    
    if (scr41_InAtom(4, 2))
        return rm41_Boardgame;
    
    if (scr41_InAtom(4, 3))
        return rm41_SmallPiggyBank;
    
    if (scr41_InAtom(4, 4))
        return rm41_SmallMeta;
    
    if (scr41_InAtom(5, 3))
    {
        if (verify(o41_Mini))
        {
            if (o41_Mini.y < 2592)
                return rm41_SmallBase;
            else
                return rm41_BookInterior;
        }
        else
        {
            return false;
        }
    }
    
    if (scr41_InAtom(5, 4))
        return rm41_SmallTrain;
    
    if (scr41_InAtom(6, 1))
        return rm41_SmallHouse3;
    
    if (scr41_InAtom(6, 4))
        return rm41_SmallHouse;
    
    if (scr41_InAtom(7, 3))
        return rm41_SmallDoorknob;
    
    if (scr41_InAtom(7, 4))
        return rm41_SmallWirePath;
    
    return false;
}
