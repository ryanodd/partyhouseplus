event_inherited();
faceLeft = false;
reloadCount = min(reloadCount, 160);

if (stunned)
{
    damage = 0;
    sprite_index = s45_eJetpackerHit;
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
    else if (hp <= 0)
    {
        vspd = approach(vspd, S_MAX_V, S_GRAVITY);
    }
    
    exit;
}
else
{
    sprite_index = s45_eJetpacker;
    image_speed = 0;
}

if (!instance_exists(o45__pAsimov))
{
    hspd = 0;
}
else if (state == 0)
{
    if (hspd == 0)
    {
        hspd = scrChoose(1, -1);
    }
    else if (place_meeting(x + (sign(hspd) * 48), y, obj_floor))
    {
        hspd *= -1;
        
        if (reloadCount > 0)
        {
            state = 1;
            moveCount = 60;
        }
    }
    
    ystart = approach(ystart, camera_get_view_y(view_get_camera(0)) + 48 + abs(lengthdir_y(64, thrownCount * 0.1) * (thrownCount > 360)), 0.1 + ((y < (camera_get_view_y(view_get_camera(0)) + 48)) * 5));
    
    if (thrownCount > 60)
        y = lerp(y, ystart + lengthdir_x(16, current_time * 0.2), 0.2);
    
    image_index = approach(image_index, 1 - (sign(x - o45__pAsimov.x) * (abs(x - o45__pAsimov.x) > 24)), 0.1);
}
else if (state == 1)
{
    if (thrownCount > 60)
        y = lerp(y, ystart + lengthdir_x(16, current_time * 0.2), 0.2);
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        moveCount = 30;
        state = 0;
    }
}

if (abs(x - o45__pAsimov.x) < 96)
{
    if (reloadCount <= 0)
    {
        with (o45__Game)
            scrSfx(soundEnemyShotBurst, 50);
        
        var obj = instance_create(x, y, o45_eBullet);
        obj.depth = depth - 1;
        obj.hspeed = image_index - 1;
        obj.vspeed = 2;
        
        if (instance_exists(o45__pAsimov))
            obj.hspeed = clamp((o45__pAsimov.x - x) * 0.01, -4, 4);
        
        shotsFired += 1;
        
        if (shotsFired >= 3)
        {
            shotsFired = 0;
            reloadCount = reloadCountMax * 3;
        }
        else
        {
            reloadCount = reloadCountMax * 0.15;
        }
        
        moveCount = 50;
    }
}
else
{
    reloadCount = reloadCountMax * 0.5;
    moveCount = 0;
}

if (thrownCount < 60)
{
    visible = thrownCount % 2;
    damage = 0;
    ystart = camera_get_view_y(view_get_camera(0)) + (64 * (thrownCount / 60));
    hspd = 0;
    reloadCount = reloadCountMax * 3;
}
else
{
    damage = 1;
}

thrownCount += 0.5;

if (reloadCount > 0)
    reloadCount -= 1;

if ((thrownCount % 4) == 0)
{
    var fx = instance_create(x + scrIRandomRange(-2, 2), y, scrChoose(o45_fxExplosionSmall, o45_fxExplosionSmall, o45_fxExplosionBig));
    
    with (fx)
    {
        vspeed = scrIRandomRange(4, 6);
        depth = 200;
        image_xscale = scrChoose(1, -1);
    }
}

if (faceLeft)
    xscale = -1;
else
    xscale = 1;
