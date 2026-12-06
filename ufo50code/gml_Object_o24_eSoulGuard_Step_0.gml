if (state == 0)
{
    if (instance_exists(o24_SoulFragment))
    {
        var fnum = instance_number(o24_SoulFragment);
        rdir = scrChoose(-1, 1);
        
        if (scrIRandomRange(0, fnum) < fnum)
        {
            fnum = scrIRandomRange(0, fnum - 1);
            ff = instance_find(o24_SoulFragment, fnum);
            xaim = ff.x;
            yaim = ff.y;
        }
        else if (instance_exists(o24_Player))
        {
            xaim = o24_Player.x;
            yaim = o24_Player.y + 24;
        }
        
        state = 1;
    }
}
else if (state == 1)
{
    if (t < 480)
        t++;
    
    if ((t % 60) == 0 && scrIRandomRange(0, 9) == 0)
    {
        t = 0;
        sprite_index = s24_eSoulGuardAtk;
        xsp = 0;
        ysp = 0;
        state = 2;
    }
    
    if ((t >= 240 && place_meeting(x, y, o24_SoulFragment)) || t >= 480)
    {
        t = scrChoose(-30, 0, 30);
        state = 0;
    }
}
else if (state == 2)
{
    if (t++ >= 45)
    {
        with (o24_Mas)
            scrSfx(soundSoulGuard, 52, false, false);
        
        t = 0;
        
        for (var i = 0; i < 6; i++)
        {
            var bdir = i * 60;
            var bul = instance_create(x + lengthdir_x(8, bdir), y + lengthdir_y(8, bdir), o24_eBullet9);
            bul.direction = bdir;
            bul.speed = 1;
        }
        
        sprite_index = s24_eSoulGuard;
        state = 0;
    }
}

if (state != 2)
{
    enemy = collision_rectangle(x - 24, y - 24, x + 24, y + 32, oEnemy, 0, 1);
    
    if (enemy)
    {
        var pdir = point_direction(x, y, enemy.x, enemy.y);
        xsp += lengthdir_x(acc * 1.5, pdir + 180);
        ysp += lengthdir_y(acc * 1.5, pdir + 180);
    }
    
    rot += (1 * rdir);
    rot = scrWrap(rot, 360);
    xrot = lengthdir_x(24, rot);
    yrot = lengthdir_y(24, rot);
    
    if (x < (xaim + xrot))
        xsp += acc;
    else
        xsp -= acc;
    
    if (y < (yaim + yrot))
        ysp += acc;
    else
        ysp -= acc;
    
    xsp = clamp(xsp, -spdMax, spdMax);
    ysp = clamp(ysp, -spdMax, spdMax);
    xx += xsp;
    yy += ysp;
}

xx = clamp(xx, camera_get_view_x(view_get_camera(0)) + 8, (camera_get_view_x(view_get_camera(0)) + 384) - 8);
yy = clamp(yy, camera_get_view_y(view_get_camera(0)) + 8, (camera_get_view_y(view_get_camera(0)) + 216) - 8);
x = round(xx);
y = round(yy);
