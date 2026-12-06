if (keyboard_check_pressed(ord("0")))
    debugOn = !debugOn;

if (keyboard_check_pressed(ord("1")))
{
    if (state == GAMESTATE_CHARSELECT || state == GAMESTATE_GAMESTART)
        exit;
    
    muteBGM();
    bgmTrig = false;
    
    if (sector == 0)
    {
        if (instance_exists(o09_PlayerEnter))
        {
            with (o09_Map)
                instance_destroy();
            
            with (o09_PlayerEnter)
                x = origX + 128;
        }
        else
        {
            with (o09__Game)
            {
                areaX = 0;
                areaY = 488;
                areaWidth = screenWidth * 2;
            }
            
            with (oPlayer)
                instance_destroy();
            
            instance_create(-80, 660, o09_PlayerEnter);
            
            if (numPlayers == 2)
            {
                obj = instance_create(-80, 692, o09_PlayerEnter);
                obj.player = 1;
            }
            
            instance_create(areaX, areaY, o09_Map2);
            sector = 6;
            killCount = 0;
        }
    }
    else if (sector == 6)
    {
        if (instance_exists(o09_PlayerEnter))
        {
            with (o09_Map2)
                instance_destroy();
            
            with (o09_PlayerEnter)
                x = origX + 128;
        }
        else
        {
            with (o09__Game)
            {
                areaX = 0;
                areaY = 864;
                areaWidth = 576;
            }
            
            with (oPlayer)
                instance_destroy();
            
            instance_create(-80, 1004, o09_PlayerEnter);
            
            if (numPlayers == 2)
            {
                obj = instance_create(-80, 1036, o09_PlayerEnter);
                obj.player = 1;
            }
            
            instance_create(areaX, areaY, o09_Map3);
            sector = 13;
            killCount = 0;
        }
    }
    else if (sector == 13)
    {
        if (instance_exists(o09_PlayerEnter))
        {
            with (o09_Map3)
                instance_destroy();
            
            with (o09_PlayerEnter)
                x = origX + 128;
        }
        else
        {
            with (o09__Game)
            {
                areaX = 0;
                areaY = 1328;
                areaWidth = screenWidth;
                areaHeight = screenHeight;
            }
            
            with (oPlayer)
                instance_destroy();
            
            instance_create(-80, 1468, o09_PlayerEnter);
            
            if (numPlayers == 2)
            {
                obj = instance_create(-80, 1500, o09_PlayerEnter);
                obj.player = 1;
            }
            
            instance_create(areaX, areaY, o09_Map4);
            sector = 20;
            killCount = 0;
        }
    }
    else if (sector == 20)
    {
        if (instance_exists(o09_PlayerEnter))
        {
            with (o09_Map4)
                instance_destroy();
            
            with (o09_PlayerEnter)
                x = origX + 128;
        }
        else
        {
            with (o09__Game)
            {
                areaX = 0;
                areaY = 1728;
                areaWidth = screenWidth * 2;
                areaHeight = screenHeight;
            }
            
            with (oPlayer)
                instance_destroy();
            
            instance_create(-80, 1876, o09_PlayerEnter);
            
            if (numPlayers == 2)
            {
                obj = instance_create(-80, 1908, o09_PlayerEnter);
                obj.player = 1;
            }
            
            instance_create(areaX, areaY, o09_Map5);
            sector = 25;
            killCount = 0;
        }
    }
    else if (sector == 25)
    {
        if (instance_exists(o09_PlayerEnter))
        {
            with (o09_Map5)
                instance_destroy();
            
            with (o09_PlayerEnter)
            {
                scr09_RecreatePlayers();
                instance_destroy();
            }
        }
        
        with (oGame)
            fadeOut = true;
        
        sector = 30;
        killCount = 0;
        genCount = 0;
    }
    else if (sector == 31)
    {
        muteBGM();
        scrSfx(soundTransition, 80);
        sector = 32;
        killCount = 0;
        genCount = 0;
        alarm[4] = -1;
        
        with (oGame)
            fadeOut = true;
    }
}

if (keyboard_check_pressed(ord("2")))
{
    with (o09__eGrunt)
    {
        if (scrOnScreenEx(0))
            instance_destroy();
    }
    
    with (o09_Landmine)
    {
        if (scrOnScreenEx(0) && activated == 0)
            event_user(0);
    }
}

if (keyboard_check_pressed(ord("3")))
{
    with (oPlayer)
        hp = hpMax;
}

if (keyboard_check_pressed(ord("4")))
{
    scr09_EndStage();
    
    if (sector < 4)
        sector = 4;
    else if (sector < 11)
        sector = 11;
    else if (sector < 18)
        sector = 18;
    else if (sector < 24)
        sector = 24;
    
    with (oPlayer)
        cash = 100;
    
    with (o09__eGrunt)
    {
        if (state > 0)
        {
            instance_create(x, y, o09_PlayerHit);
            hp = 0;
        }
    }
}

if (keyboard_check_pressed(ord("5")))
{
    with (o09__Player)
    {
        myPower = 2;
        myRecov = 2;
        myTough = 2;
        landTime = 10 - (myRecov * 2);
    }
}

if (keyboard_check_pressed(ord("6")))
    godMode = !godMode;

if (keyboard_check_pressed(ord("7")))
{
    with (oPlayer)
        hp = 0;
    
    p1_hp = 0;
    p2_hp = 0;
}

if (keyboard_check_pressed(ord("8")))
{
    with (oPlayer)
        event_user(1);
}
