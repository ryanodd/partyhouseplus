event_inherited();

if (instance_exists(oPlayer))
    dir = point_direction(x, y, oPlayer.x, oPlayer.y);

if (state == 0)
{
    invincibility = 999;
    
    if (y < stopY)
    {
        scrSfx(sfx_magic04, 40);
        var rDir = scrIRandomRange(0, 35) * 10;
        
        for (var i = 0; i < 5; i++)
        {
            var fxdir = (i * 72) + rDir;
            var xfx = x + lengthdir_x(20, fxdir);
            var yfx = y + lengthdir_y(20, fxdir);
            var fx = scrFX(s17_CloudPuff, 0.2, xfx, yfx);
            fx.direction = 270;
            fx.speed = scrIRandomRange(2, 5);
            fx.depth = 900;
        }
        
        visible = true;
        image_speed = 1;
        zVel = 3;
        hasShadow = true;
        speed = 0;
        state = 1;
    }
}
else if (state == 1)
{
    if (zVel > -3)
    {
        zVel -= 0.1;
        image_speed -= 0.01;
    }
    else if (z <= 0)
    {
        z = 0;
        zVel = 0;
        alarm[0] = 1;
        speed = 1;
        direction = 270;
        image_index = floor(image_index);
        image_speed = 1/3;
        invincibility = 0;
        state = 2;
    }
}

z += zVel;
