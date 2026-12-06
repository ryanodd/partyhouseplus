function scr41_GetLevel()
{
    if (!verify(o41_Game))
        return false;
    
    global.mmLevel = o41_Game.ROOM_LEVEL[room];
    return global.mmLevel;
}
