if (state == 0)
{
    if (tDraw < 2)
        tDraw++;
    else
        tDraw = 0;
    
    if (rombo > 16)
        rombo *= 0.8;
    
    if (rombo < 16)
        rombo = 16;
    
    var check = instance_place(x, y, o28_CheckpointH);
    
    if (check)
    {
        if (y <= (check.y + 8))
        {
            if (instance_exists(dad))
            {
                var uSpawn = instance_create(x, y, o28_UFO);
                uSpawn.human = human;
                uSpawn.sUfo = sUfo;
                uSpawn.sprite_index = sUfo;
                uSpawn.lap = lap;
                uSpawn.lapPos = lapPos;
                uSpawn.num = num;
                uSpawn.myId = myId;
                uSpawn.dad = dad;
                uSpawn.inGoal = inGoal;
                uSpawn.ySpeed = -1.5;
                ySpeedXtra = -0.5;
                uSpawn.sNum = sNum;
                dad.racer[sNum] = uSpawn;
                
                if (firstSpawn == true)
                    dad.uCount++;
                
                with (dad)
                    scr28_RankUpdate();
            }
            
            scrFX(s28_Circle, 0.5, x - 8, y - 8);
            instance_destroy();
        }
    }
}
else if (state == 10)
{
    if (t++ >= 45)
    {
        scrSfx(sfx_launch00, 81);
        t = 0;
        x = xshot;
        y = yshot;
        vspeed = -5;
        gravity = 0.04;
        scrFX(s28_Launch, 0.5, xshot - 8, yshot - 8);
        state = 0;
    }
}
