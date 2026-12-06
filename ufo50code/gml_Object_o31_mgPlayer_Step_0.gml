if (!win)
    scrGetInput(nPlayer);

if (pressUp)
    dirBuffer = 1;
else if (pressDown)
    dirBuffer = 3;

if (pressLeft)
    dirBuffer = 2;
else if (pressRight)
    dirBuffer = 0;

if (state == 0)
{
    dir = dirBuffer * 90;
    
    if (ti >= 0)
    {
        if (ti-- == 0)
        {
            imgB = 0;
            ti = -1;
        }
    }
    
    if (!place_meeting(x, y, o31_mgFloor))
    {
        if (!revive)
            death = true;
    }
}
else if (state == 1)
{
    dir = dirBuffer * 90;
    imgB = 1;
    spd = 2/3;
    zspd = -6;
    state = 2;
}
else if (state == 2)
{
    x += lengthdir_x(spd, dir);
    y += lengthdir_y(spd, dir);
    zspd += 0.5;
    z += zspd;
    z = min(z, 0);
    
    if (t == 6)
        imgB = 0;
    
    if (t++ == 23)
    {
        t = 0;
        x = scrQuantize(x, 16);
        y = scrQuantize(y, 16);
        imgB = 2;
        ti = 6;
        state = 0;
        
        if (win)
        {
            dir = 270;
            t = 0;
            spd = 0;
            state = 90;
        }
    }
}
else if (state == 90)
{
    if (ti >= 0)
    {
        if (ti-- == 0)
        {
            imgB = 0;
            ti = -1;
        }
    }
    
    if (t++ >= 8)
    {
        t = 0;
        zspd = -6;
        imgB = 1;
        state = 2;
    }
}

if (!revive)
{
    var coin = instance_position(x + 8, y + 8, o31_mgCoin);
    
    if (instance_exists(coin) && z > -20)
    {
        if (coin.state == 0)
        {
            with (coin)
            {
                image_speed = 1;
                depth -= 100;
                state = 1;
            }
            
            with (o31_mgMas)
                event_user(EVENT_SCORE_POINT);
        }
    }
    
    var enemy = instance_position(x + 8, y + 8, oEnemy);
    
    if (instance_exists(enemy))
    {
        if (enemy.dealDamage)
        {
            if (abs(z - enemy.z) < 10)
                death = true;
        }
    }
    
    if (instance_position(x + 8, y + 8, oHarm))
    {
        if (z == 0)
            death = true;
    }
}

if (death)
{
    with (o31_mgMas)
        scrSfx(soundMinigameDie, 60, false, false);
    
    death = false;
    var expl = instance_create(x, y, o31_mgExplosion);
    expl.x = x;
    expl.y = y;
    expl.z = z;
    expl.depth = depth - 100;
    
    if (global.g31_ticket > 0)
    {
        dir = 90;
        dirBuffer = 1;
        revive = true;
    }
    else
    {
        with (o31_mgMas)
        {
            players--;
            
            if (players <= 0)
            {
                state = 90;
                
                with (o31_mgFloor)
                    warn = false;
            }
        }
        
        instance_destroy();
        exit;
    }
}

if (revive)
{
    tRevive++;
    
    if (tRevive == 90)
    {
        with (o31_mgMas)
        {
            scrSfx(soundMinigameRevive, 60);
            global.g31_ticket--;
        }
    }
    
    if (tRevive < 180)
    {
        x = 48;
        y = 128;
    }
    
    if (tRevive >= 300)
    {
        tRevive = 0;
        revive = false;
    }
}

if (dir == 90 || dir == 180)
    imgA = 1;
else
    imgA = 0;

image_index = (imgA * 3) + imgB;

if (dir <= 90)
    xface = 1;
else
    xface = -1;

depth = 100 - (x / 16) - ((y / 16) * 10) - 1;

if (nPlayer == 1)
{
    if (place_meeting(x, y, oPlayer))
    {
        yStack = -8;
        depth -= 1;
    }
    else
    {
        yStack = 0;
    }
}
