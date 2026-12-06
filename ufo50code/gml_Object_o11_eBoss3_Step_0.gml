if (!active)
    exit;

var currFloor = round((y - camera_get_view_y(view_get_camera(0)) - 80) / 32);

if (state == 0)
{
    y -= 192;
    yy = y;
    image_index = 1;
    state = 12;
}

if (state == 10)
{
    if (place_meeting(x + (face * spd), y, oBlockPar))
        face *= -1;
    
    scrMovX(face * spd);
    
    if (tImg++ >= 5)
    {
        tImg = 0;
        image_index++;
        
        if (image_index >= 3)
            image_index = 0;
    }
    
    if (!(place_meeting(x, y + 1, oBlockPar) || place_meeting(x, y + 1, oCliff)))
    {
        ysp = 0;
        y++;
        yy = y;
        image_index = 1;
        state = 12;
    }
    
    var p = scr11_playerfind(x, y);
    
    if (p != -1)
    {
        var pp = false;
        
        if (currFloor == 2)
        {
            if (abs(x - (camera_get_view_x(view_get_camera(0)) + 192)) < 2 || abs(x - (camera_get_view_x(view_get_camera(0)) + 80)) < 2 || abs(x - ((camera_get_view_x(view_get_camera(0)) + 384) - 80)) < 2)
                pp = true;
        }
        else if (currFloor == 1)
        {
            if (abs(x - (camera_get_view_x(view_get_camera(0)) + 132)) < 2 || abs(x - ((camera_get_view_x(view_get_camera(0)) + 384) - 132)) < 2)
                pp = true;
        }
        
        if (pp)
        {
            if (p.y <= (y + 8) && scrIRandomRange(0, 1) == 0)
            {
                scrSfx(sfx_kneel00, 40);
                
                if (p.x < x)
                    face = -1;
                else
                    face = 1;
                
                image_index = 3;
                state++;
            }
        }
    }
    
    if (tShot++ >= 150)
    {
        tShot = 0;
        
        if (scrIRandomRange(0, 1) == 0)
        {
            image_index = 1;
            shot = false;
            ysp = -1.5;
            p = scr11_playerfind(x, y);
            
            if (p != -1)
            {
                if (p.x < x)
                    face = -1;
                else
                    face = 1;
            }
            
            state = 20;
        }
    }
}
else if (state == 11)
{
    if (t++ >= 20)
    {
        scrSfx(sfx_jump04, 41);
        t = 0;
        ysp = -2;
        image_index = 1;
        state++;
    }
}
else if (state == 12)
{
    if (place_meeting(x + (face * spd), y, oBlockPar))
        face *= -1;
    
    scrMovX(face * spd * 0.8);
    ysp += 0.05;
    var f = scrMovGrav(ysp);
    
    if (f != 0)
        state = 10;
}
else if (state == 20)
{
    if (!shot)
    {
        var p = scr11_playerfind(x, y);
        
        if (p != -1)
        {
            if (p.x < x)
                face = -1;
            else
                face = 1;
            
            if (ysp >= 0)
            {
                scrSfx(sfx_shot20, 42);
                shot = true;
                var bdir = point_direction(x, y, p.x, p.y);
                bdir = round(bdir / 15) * 15;
                var b = instance_create(x, y, o11_Bullet01);
                b.direction = bdir;
                b.speed = 1.5;
            }
        }
    }
    
    scrMovX(-face * spd * 0.5);
    ysp += 0.05;
    var f = scrMovGrav(ysp);
    
    if (f != 0)
        state = 10;
}

if (dHit)
{
    dHit = false;
    life--;
    pstate = state;
    pimg = image_index;
    image_index = 0;
    dangerous = false;
    invincible = 3;
    state = 50;
}

if (state == 50)
{
    if ((tDamage % 3) == 0)
        xShake = scrChoose(-2, -1, -1, 0, 0, 0, 1, 1, 2);
    
    if (life > 0)
    {
        if (tDamage++ >= 75)
        {
            tDamage = 0;
            xShake = 0;
            image_index = pimg;
            dangerous = true;
            invincible = 2;
            state = pstate;
        }
    }
    else if (tDamage++ >= 150)
    {
        scrSfx(sfx_explosion06, 80);
        scrFX(s11_FxExpl, 0.5, x - 8, y - 16);
        scrFX(s11_FxExpl, 0.5, x + 8, y - 16);
        scrFX(s11_FxExpl, 0.5, x - 8, y);
        scrFX(s11_FxExpl, 0.5, x + 8, y);
        
        with (o11__BulletPar)
            instance_destroy();
        
        if (instance_exists(o11_Mas))
        {
            o11_Mas.endType = 2;
            o11_Mas.t = 0;
            o11_Mas.state = 150;
        }
        
        instance_destroy();
    }
}
