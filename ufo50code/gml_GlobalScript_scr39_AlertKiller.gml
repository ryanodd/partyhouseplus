function scr39_AlertKiller()
{
    if (!instance_exists(o39_aKiller) && o39__Game.killerMeet > 0)
    {
        if (o39__Game.killerTime > 8)
        {
            o39__Game.killerMeet = 3;
            o39__Game.killerCount = 30;
            o39__Game.killerTime = 10;
        }
    }
    
    o39__Game.skipSave = true;
}
