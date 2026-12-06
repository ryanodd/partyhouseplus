event_inherited();

if (state == -99)
{
    if (type == 0)
        sprite_index = s45_eCarBrownDamaged;
    else
        sprite_index = s45_eCarWhiteDamaged;
    
    direction = 180;
    speed = 2;
    exit;
}
else if (state == 0)
{
    if (type == 0)
    {
        if (hp > 200)
        {
            sprite_index = s45_eCarBrown;
        }
        else
        {
            if (!sfxTrig)
            {
                with (o45__Game)
                    scrSfx(soundCarDamage, 50, false, false);
                
                sfxTrig = true;
            }
            
            sprite_index = s45_eCarBrownDamaged;
        }
        
        if (x > (camera_get_view_x(view_get_camera(0)) + 288))
        {
            direction = 180;
            speed = 1;
        }
        else
        {
            speed = 0;
            
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else
            {
                state = 100;
                moveCount = 60;
            }
        }
    }
    else
    {
        if (hp > 200)
        {
            sprite_index = s45_eCarWhite;
        }
        else
        {
            if (!sfxTrig)
            {
                with (o45__Game)
                    scrSfx(soundCarDamage, 50, false, false);
                
                sfxTrig = true;
            }
            
            sprite_index = s45_eCarWhiteDamaged;
        }
        
        direction = 180;
        speed = 0.5;
    }
}
else if (state == 1)
{
    speed = 0.5;
}
else if (state == 100)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        with (o45__Game)
            scrSfx(soundEnemyShotSpread, 80, false, false);
        
        state = 101;
        moveCount = 30;
        var _dir = 140;
        
        while (_dir <= 220)
        {
            with (instance_create(x - 12, y + 32, o45_eBullet))
            {
                direction = _dir;
                speed = 4;
                z = 16;
            }
            
            _dir += (40 - ((shotsFired % 2) * 20));
        }
        
        shotsFired += 1;
    }
}
else if (state == 101)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else if (shotsFired < 4)
    {
        state = 0;
    }
    else
    {
        state = 1;
        
        if (mode == 1)
            direction = 200;
        else if (mode == 2)
            direction = 160;
        
        moveCount = 60;
    }
}
