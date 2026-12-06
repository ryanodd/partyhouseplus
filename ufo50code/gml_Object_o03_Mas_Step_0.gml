if (global.numPlayers == 2)
{
    if (spawnTimeP1 != -1)
    {
        if (spawnTimeP1 > 0)
        {
            spawnTimeP1 -= 1;
        }
        else
        {
            with (instance_create(3976, 96, o03_Ufo))
                state = 0;
            
            spawnTimeP1 = -1;
        }
    }
    
    if (spawnTimeP2 != -1)
    {
        if (spawnTimeP2 > 0)
        {
            spawnTimeP2 -= 1;
        }
        else
        {
            with (instance_create(4088, 96, o03_Ufo))
            {
                state = 0;
                num = 1;
            }
            
            spawnTimeP2 = -1;
        }
    }
    
    exit;
}

if (timeActive)
{
    time60++;
    
    if (time60 == 60)
    {
        time60 = 0;
        timeSec++;
        
        if (timeSec == 60)
        {
            timeSec = 0;
            timeMin++;
        }
    }
}

if (rtrans == 1)
{
    if (trantime < 30)
    {
        trantime++;
    }
    else
    {
        event_user(1);
        trantime = 0;
        rtrans = 2;
    }
    
    transUfoAnim += 0.5;
    transUfoAnim %= 2;
}
else if (rtrans == 2)
{
    var _xv = camera_get_view_x(view_get_camera(0));
    
    if (_xv < nview)
    {
        _xv += transSpeed;
        set_xview(_xv);
    }
    else
    {
        if ((currStage % 10) == 4)
            tTrans = -45;
        
        rtrans = 3;
    }
}
else if (rtrans == 3)
{
    if (stateBgm == 0 && currStage != 48 && room != rm03_UFO_w6)
    {
        if ((currStage % 10) == 4)
            scrBGM(bgm03_bonus);
        else if (currStage == 49)
            scrBGM(bgm03_end);
        else if ((currStage % 10) == 9)
            scrBGM(bgm03_boss);
        else
            scrBGM(stageBgm[currWorld]);
        
        stateBgm = 1;
    }
    
    if (tTrans++ == 45)
    {
        tTrans = 0;
        event_user(2);
        set_xview(nview);
        spawnTime = 0;
        rtrans = 0;
    }
}

if (spawnTime != -1)
{
    if (spawnTime > 0)
    {
        spawnTime--;
    }
    else if (global.g03_lives >= 0)
    {
        if (stateBgm == 0 && currStage != 48 && room != rm03_UFO_w6)
        {
            scrBGM(stageBgm[currWorld]);
            stateBgm = 1;
        }
        
        scrSfx(soundUfoSpawn, 70);
        spawnTime = -1;
        
        with (o03_Ufo)
            instance_destroy();
        
        instance_create(spawn[currRoom].x + 8, spawn[currRoom].y + 8, o03_UfoSpawn);
        
        if (room == rm03_UFO_w6 && global.g03_lives <= 0)
        {
            global.g03_lives = 1;
            room_restart();
        }
    }
    else if (t++ >= 150)
    {
        scrSaveGame(0);
        scrHighscore(global.currGameID, points, -1);
        scrExitToTitleScreen();
    }
}
