if (dead)
{
    if (t++ >= 4)
    {
        t = 0;
        y++;
    }
    
    exit;
}

if (tBody++ >= 30)
{
    tBody = 0;
    
    if (iBody == 0)
        iBody = 1;
    else
        iBody = 0;
}

nSine += 3;

if (nSine >= 360)
    nSine -= 360;

if (tSpikes++ >= 8)
{
    tSpikes = 0;
    
    if (iSpikes++ >= 3)
        iSpikes = 0;
}

if (state == 0)
{
    move = true;
    spd = -2;
    image_speed = 0.5;
    state = 1;
}
else if (state == 1)
{
    if (x <= (camera_get_view_x(view_get_camera(0)) + 192))
    {
        with (o38_Mas)
        {
            scrBGM(bgm38_boss);
            stateBGM = 1;
        }
        
        x = camera_get_view_x(view_get_camera(0)) + 192;
        move = false;
        image_speed = 0;
        image_index = floor(image_index);
        
        with (head)
        {
            life = 110;
            state = 10;
        }
        
        state = 10;
    }
}

if (state == 10)
{
    if (t-- <= 0)
    {
        t = 0;
        
        if (scrIRandomRange(0, 3) > 0)
        {
            if (pos == 0)
                dir = 1;
            else if (pos == 2)
                dir = -1;
            else
                dir = scrChoose(-1, 1);
            
            image_speed = 0.2 * -dir;
            spd = 0.5 * dir;
            move = true;
            state = 20;
        }
        else
        {
            with (o38_Mas)
                scrSfx(soundKlordRevUp, 54);
            
            image_speed = 0.5;
            state = 30;
        }
    }
}
else if (state == 20)
{
    if (t++ >= 31)
    {
        t = scrChoose(1, 2, 3) * 60;
        move = false;
        pos += dir;
        image_speed = 0;
        image_index = floor(image_index);
        state = 10;
    }
}
else if (state == 30)
{
    tBody += 4;
    tSpikes++;
    
    if (t++ >= 46)
    {
        t = 0;
        x1 = x;
        x2 = 32;
        spd = -2;
        move = true;
        state++;
    }
}
else if (state == 31)
{
    if (x <= x2)
    {
        t = 0;
        move = false;
        x = x2;
        image_speed = 0;
        image_index = floor(image_index);
        state++;
    }
}
else if (state == 32)
{
    if (t++ >= 120)
    {
        t = 0;
        image_speed = -0.1;
        spd = 0.5;
        move = true;
        state++;
    }
}
else if (state == 33)
{
    if (x >= x1)
    {
        t = scrChoose(1, 2, 3) * 60;
        move = false;
        x = x1;
        image_speed = 0;
        image_index = floor(image_index);
        state = 10;
    }
}

if (move)
{
    var p = instance_place(x, y - 32, oPlayer);
    
    if (p)
    {
        if (p.state == 0)
        {
            p.x += spd;
            p.xx += spd;
        }
    }
    
    p = instance_place(x + (sign(spd) * 2), y, oPlayer);
    
    if (p)
    {
        p.x += spd;
        p.xx += spd;
    }
    
    xx += spd;
    x = floor(xx);
    
    if (instance_exists(wall))
    {
        with (wall)
        {
            p = instance_place(x + (sign(other.spd) * 2), y, oPlayer);
            
            if (p)
            {
                p.x += other.spd;
                p.xx += other.spd;
            }
        }
        
        wall.x = x + 96;
    }
    
    if (instance_exists(spikes))
        spikes.x = x - 8;
}

if (state >= 10)
{
    if (tMissile-- <= 0)
    {
        with (o38_Mas)
            scrSfx(soundKlordMissile, 50);
        
        tMissile = 30;
        var b = instance_create(x + 160, y - 32, o38_MissileB);
        b.speed = 2.5;
        b.direction = 67.5;
        b.riser = true;
        b.track = false;
        b.image_index = 3;
        
        if (stepMissile++ >= 2)
        {
            stepMissile = 0;
            tMissile = scrChoose(300, 360, 420, 480);
        }
    }
}
