if (verify(o07_Player))
{
    if (o07_Player.dead)
        exit;
    
    with (o07_Player)
    {
        respawnPosX = other.x + 16;
        respawnPosY = other.y + 33;
    }
    
    if (sprite_index == s07_SaveStationOff)
    {
        sprite_index = s07_SaveStationCharge;
        chargeCount = 100;
        
        with (o07__Game)
        {
            saveAtStation = true;
            savePosX = other.x + 16;
            savePosY = other.y + 33;
            savePosFlip = false;
            
            if (saveDelay == 0)
            {
                saveDelay = saveDelayMax;
                scrSaveGame(0);
            }
        }
    }
}
