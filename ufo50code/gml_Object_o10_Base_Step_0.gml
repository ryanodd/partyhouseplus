if (saveGame > 1)
    saveGame--;

if (saveGame == 1 && !global.textboxExists)
{
    if (x == 2400 && y == 48)
        o10_Game.startBase = 1;
    else
        o10_Game.startBase = 0;
    
    scrSaveGame(0);
    saveGame = 0;
    o10_Game.roomPrev = room;
    global.g10_playerIsDead = true;
    room_restart();
}
