if (keyboard_check_pressed(ord("1")))
{
    if (state == STATE_LEVEL_PLAY)
    {
        with (o29_Exit)
        {
            if (object_index != o29_ExitPit)
            {
                with (o29_Player)
                {
                    invincibility = 100;
                    x = other.x + 16;
                    aX = x;
                    y = other.y + 16;
                    aY = y;
                    set_xview(x - 128);
                }
            }
        }
    }
    else if (state == STATE_LEVEL_INTRO)
    {
        lvl++;
        
        if (lvl == 2)
            lvl = 3;
        
        if (lvl >= 12)
            lvl = 1;
    }
}

if (keyboard_check_pressed(ord("2")))
{
    with (o29_MotherShip)
        x += 384;
    
    with (o29_Player)
        aX += 384;
    
    with (o29_PlayerParachute)
        aX += 384;
    
    set_xview(camera_get_view_x(view_get_camera(0)) + 384);
}

if (keyboard_check_pressed(ord("3")))
    myLives += 10;

if (keyboard_check_pressed(ord("4")))
{
    lvl = 11;
    
    with (o29_Exit)
    {
        with (o29_Player)
        {
            invincibility = 100;
            x = other.x + 16;
            aX = x;
            y = other.y + 16;
            aY = y;
            set_xview(x - 128);
        }
    }
}

if (keyboard_check_pressed(ord("5")))
{
    with (o29_BossMonster)
    {
        state = STATE_MAN;
        hp = 0;
    }
}

if (keyboard_check_pressed(ord("6")))
{
    if (!instance_exists(o29_Player))
        exit;
    
    var distToTeleporter = 99999999;
    var nextTeleporter = -4;
    
    with (o29_Checkpoint)
    {
        dist = x - o29_Player.x;
        
        if (x > o29_Player.x && dist < distToTeleporter)
        {
            dist = distToTeleporter;
            nextTeleporter = id;
        }
    }
    
    if (instance_exists(nextTeleporter))
    {
        o29_Player.x = nextTeleporter.x + 16;
        o29_Player.y = nextTeleporter.y + 16;
        o29_Player.aX = o29_Player.x;
        o29_Player.aY = o29_Player.y;
    }
}
