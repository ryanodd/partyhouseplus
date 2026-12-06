event_inherited();

if (state < 0)
    exit;

if (photoed)
    exit;

if (!scrOnScreenEx(16))
{
    if (x < (camera_get_view_x(view_get_camera(0)) + 192))
        instance_destroy();
    
    exit;
}

if (t++ == 60)
{
    pulse++;
    
    if (pulse == 7)
    {
        sprite_index = s46_ePulsarCharge;
        image_index = 0;
        image_speed = 0.25;
    }
    
    if (pulse < 8)
    {
        t = 0;
        var pp = scr46_ClosestPlayer(x, y);
        
        if (verify(pp))
        {
            direction = round(point_direction(x, y, pp.x, pp.y) / 10) * 10;
            direction += (scrIRandomRange(-1, 1) * 10);
        }
        else
        {
            direction = scrIRandomRange(0, 35) * 10;
        }
        
        spd = 2;
    }
    else
    {
        if (verify(o46_Mas))
            scrSfx(o46_Mas.soundEnemyKamikaze, 45);
        
        for (var i = 0; i < 8; i++)
        {
            var bdir = 45 * i;
            var bullet = instance_create(x + lengthdir_x(4, bdir), y + lengthdir_y(4, bdir), o46_eBullet3);
            bullet.direction = bdir;
            bullet.speed = 0.5;
        }
        
        scr46_FxPuff(x, y, 0);
        instance_destroy();
        exit;
    }
}

if (spd > 0.1)
{
    var xs = lengthdir_x(spd, direction);
    var ys = lengthdir_y(spd, direction);
    
    if (!place_meeting(x, y + ys, oBlockPar))
        y += ys;
    
    if (!place_meeting(x + xs, y, oBlockPar))
        x += xs;
    
    spd -= 0.04;
}
