event_inherited();

if (!sfxTrig)
{
    with (o45__Game)
        scrSfx(soundChopperEntry, 50);
    
    sfxTrig = true;
}

player = o45__pEngle;

if (!verify(player))
    exit;

if (instance_exists(oTextBox) || o45__Game.state == -99)
{
    speed = 0;
    hspd = 0;
    image_speed = 0;
    exit;
}

with (player)
{
    if (eng_intro < 150)
    {
        speed = 0;
        image_speed = 0;
        exit;
    }
}

image_speed = 0.2;

if (state > -1)
{
    ySin = sin(degtorad(ySinChange));
    ySinChange += 2;
    
    if (ySinChange > 360)
        ySinChange -= 360;
}

if (state == -99)
{
    sprite_index = s45_eHelicopter;
    
    if (vspeed > -4)
        vspeed -= 0.05;
    
    if (y < (camera_get_view_y(view_get_camera(0)) - 48))
        instance_destroy();
}
else if (state == -1)
{
    if (player.x < (x - 32))
    {
        if (hspeed > -1)
            hspeed -= 0.1;
    }
    else if (player.x > (x + 32))
    {
        if (hspeed < 1)
            hspeed += 0.1;
    }
    else if (hspeed > 0)
    {
        hspeed -= 0.1;
    }
    else
    {
        hspeed += 0.1;
    }
    
    if (y < (camera_get_view_y(view_get_camera(0)) + 41))
    {
        vspeed = 2;
    }
    else if (vspeed > 0)
    {
        vspeed -= 1;
    }
    else
    {
        vspeed = 0;
        state = 0;
        moveCount = 60;
        alarm[0] = 1;
    }
}
else if (state == 0)
{
    if (player.x < (x - 32))
    {
        if (hspeed > -2)
            hspeed -= 0.05;
    }
    else if (player.x > (x + 32))
    {
        if (hspeed < 2)
            hspeed += 0.05;
    }
    else
    {
        speed -= 0.05;
    }
    
    if (moveCount > 0)
        moveCount -= 1;
    else
        state = 1;
}
else if (state == 1)
{
    if (moveCount-- <= 0)
    {
        sprite_index = s45_ePsycowShoot;
        
        if (hp < (hpMax * 0.5) && scrChoose(0, 1, 1))
        {
            instance_create(x + 12, y - 2, o45_eWNade);
        }
        else
        {
            with (o45__Game)
                scrSfx(soundEnemyShotNormal, 80, false, false);
            
            with (instance_create(x + 12, y - 2, o45_eShotFront))
                bulletSpeed = 4;
        }
        
        if (scrIRandomRange(0, hpMax) < hp || abs(player.x - x) > 64)
        {
            state = 0;
            moveCount = 120;
        }
        else
        {
            moveCount = 30;
        }
    }
}
