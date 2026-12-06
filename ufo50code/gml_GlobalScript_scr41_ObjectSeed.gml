function scr41_ObjectSeed()
{
    if (!verify(o41_Game))
        return false;
    
    scr41_GetLevel();
    
    if (global.mmLevel == LEVEL_MICRO)
    {
        var roomID;
        
        if (o41_Game.interior)
            roomID = o41_Game.interior;
        else
            roomID = rm41_Small;
        
        if (!global.mmObjUnder.on)
        {
            if (!o41_Game.microInterior)
                return (1 * xstart) + (100 * ystart) + (10000 * o41_Game.smallX) + (1000000 * o41_Game.smallY) + (100000000 * o41_Game.ROOM_ID[roomID]);
            else
                return -1 * (xstart + (100 * ystart) + (10000 * o41_Game.smallX) + (1000000 * o41_Game.smallY) + (100000000 * o41_Game.ROOM_ID[roomID]));
        }
        else if (!o41_Game.microInterior)
        {
            return (1 * xstart) + (10000 * ystart) + global.mmObjUnder.seed;
        }
        else
        {
            return -1 * (xstart + (10000 * ystart) + global.mmObjUnder.seed);
        }
    }
    else
    {
        return (1 * xstart) + (10000 * ystart) + (100000000 * o41_Game.ROOM_ID[room]);
    }
}
