if (tFlash)
    tFlash--;

if (tWait-- <= 0)
{
    if ((o39__Game.currRoom >= 12 && o39__Game.currRoom <= 21) || o39__Game.currRoom == 28)
        tWait = rand(10, 20) * 60;
    else
        tWait = rand(3, 7) * 60;
    
    if (scrOnScreenEx(0) && rand(0, 3) == 0)
    {
        scrSfx(o39__Game.soundThunder[scrChoose(0, 1, 2)], 20);
        tFlash = 30;
        
        if (!instance_exists(o39_aKiller) && o39__Game.killerMeet > 0 && o39__Game.killerTime > 40)
        {
            with (o39_aSilhouette)
                visible = true;
        }
        else
        {
            with (o39_aSilhouette)
                visible = false;
        }
    }
}
