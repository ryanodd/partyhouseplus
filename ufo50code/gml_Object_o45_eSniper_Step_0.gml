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

if (stunned)
{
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
    image_speed = 0.2;
}

if (on_ground)
{
    if (!instance_exists(o45__pAsimov))
    {
        hspd = 0;
    }
    else if (state == 0)
    {
        hspd = 0;
        sprite_index = s45_eSniper;
        
        if (point_distance(x, y, o45__pAsimov.x, o45__pAsimov.y) < 260 && scrOnScreen())
        {
            if (reloadCount == 0)
            {
                sprite_index = s45_eSniperShoot;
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
            reloadCount = reloadCountMax * 0.5;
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
            
            if (faceLeft)
            {
                var obj = instance_create(x - 16, y - 4, o45_eBullet);
                obj.direction = 180;
                obj.speed = 3;
            }
            else
            {
                var obj = instance_create(x + 16, y - 4, o45_eBullet);
                obj.direction = 0;
                obj.speed = 3;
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
}
else
{
    vspd = approach(vspd, S_MAX_V, S_GRAVITY);
}

if (instance_exists(o45__pAsimov) && sprite_index == s45_eSniper)
{
    if (o45__pAsimov.x < x)
        faceLeft = true;
    else
        faceLeft = false;
}

if (sprite_index != s45_eSniperShoot)
    sprite_index = s45_eSniper;

if (thrownCount > 0)
    thrownCount -= 1;

if (faceLeft)
    xscale = -1;
else
    xscale = 1;
