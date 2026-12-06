if (instance_exists(oTextBox) || o45__Game.state == -99 || !verify(o45__pAsimov))
{
    speed = 0;
    hspd = 0;
    exit;
}

with (o45__pAsimov)
{
    if (aes_intro < 100)
        exit;
}

event_inherited();
image_speed = 0;

if (rise < 40 && !(stunned && hp <= 0))
{
    damage = -1;
    vspd = 0;
    hspd = 0;
    stunned = false;
    hp = 1;
    x = xstart;
    y = ystart;
    
    if ((abs(x - o45__pAsimov.x) < 64 && o45__pAsimov.y > (y + 16)) || rise > 20)
        rise++;
    else
        rise = max(rise - 1, 0);
    
    if (rise < 40)
        exit;
}
else
{
    damage = 1;
}

if (stunned && hp <= 0)
{
    rise = 40;
    sprite_index = s45_eSniperHit;
    image_speed = 0;
    
    if (hp > 0)
    {
        image_index = 0;
    }
    else if (on_ground)
    {
        image_index = min(image_index + 1, 2);
        
        if (vspd >= 1 && image_index < 2)
        {
            on_ground = false;
            vspd = -vspd * 0.8;
            hspd = hspd / 2;
        }
        else
        {
            vspd = 0;
            hspd = approach(hspd, 0, 0.5);
            
            if (!dead)
            {
                dead = true;
                blink = 999;
                alarm[10] = 120;
                alarm[11] = 1;
            }
        }
    }
    else
    {
        vspd = approach(vspd, S_MAX_V, S_GRAVITY);
    }
    
    exit;
}
else
{
    x = xstart;
    y = ystart;
    hspd = 0;
    vspd = 0;
    image_speed = 0.2;
}

if (state == 0)
{
    hspd = 0;
    
    if (sprite_index == s45_eSniperBG)
    {
        faceLeft = 0;
        
        if (o45__pAsimov.x < (x - 16))
            image_index = approach(image_index, 1, 1);
        else if (o45__pAsimov.x > (x + 16))
            image_index = approach(image_index, 3, 1);
        else
            image_index = approach(image_index, 2, 1);
        
        if (abs(angle_difference(0, point_direction(0, y, abs(x - o45__pAsimov.x), o45__pAsimov.y))) < 45)
        {
            if (o45__pAsimov.x < x)
                image_index = approach(image_index, 0.5, 1);
            else if (o45__pAsimov.x > x)
                image_index = approach(image_index, 3.5, 1);
        }
        else if (o45__pAsimov.y < (y + 16))
        {
            rise = 20;
            image_index = 0;
        }
    }
    
    if (point_distance(x, y, o45__pAsimov.x, o45__pAsimov.y) < 260 && scrOnScreenEx(16))
    {
        if (reloadCount == 0)
        {
            state = 1;
            moveCount = 30;
        }
        else
        {
            reloadCount -= 1;
        }
    }
    else
    {
        moveCount = 0;
    }
}
else if (state == 1)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        with (o45__Game)
            scrSfx(soundEnemyShotNormal, 80, false, false);
        
        if ((image_index % 1) != 0.5)
        {
            with (instance_create(x + lengthdir_x(24, 270 + (12.5 * (image_index - 2))), y + 8 + lengthdir_y(24, 270 + (12.5 * (image_index - 2))), o45_eBullet))
            {
                direction = 270 + (22.5 * (other.image_index - 2));
                speed = 2;
            }
        }
        else
        {
            with (instance_create(x + lengthdir_x(24, 90 - (90 * xscale)), y + 12 + lengthdir_y(24, 90 - (90 * xscale)), o45_eBullet))
            {
                direction = 90 - (90 * other.xscale);
                speed = 2;
            }
        }
        
        state = 2;
        moveCount = 20;
        
        with (o45_aCat)
        {
            if (point_distance(x, y, other.x, other.y) < 96)
            {
                if (x > camera_get_view_x(view_get_camera(0)) && x < (camera_get_view_x(view_get_camera(0)) + 384))
                {
                    fearful = true;
                    hspd = -sign(other.x - x);
                }
            }
        }
    }
}
else if (state == 2)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        state = 0;
        reloadCount = reloadCountMax;
    }
}

if (instance_exists(o45__pAsimov) && sprite_index == s45_eSniper)
{
    if (o45__pAsimov.x < x)
        faceLeft = true;
    else
        faceLeft = false;
}

if (sprite_index != s45_eSniperShoot)
{
    sprite_index = s45_eSniperBG;
    image_speed = 0;
}

if (thrownCount > 0)
    thrownCount -= 1;
