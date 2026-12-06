event_inherited();
image_index %= 2;

if (!init)
{
    ysp = lengthdir_y(1, dir);
    sine = dir + 180;
    
    if (verify(oPlayer))
    {
        if (oPlayer.x > x)
            face = 1;
    }
    
    init = true;
}

sine += 2;

if (sine >= 360)
    sine -= 360;

ysin = dsin(sine) * 1.3;

if (damageValue == 0)
{
    if (tDam++ >= 60)
    {
        life = 2;
        damageValue = 2;
    }
}

if (state == 0)
{
    if (t < 25)
    {
        t++;
    }
    else
    {
        t = 0;
        state++;
    }
}
else if (state == 1)
{
    if (abs(ysp) > 0)
    {
        ysp *= 0.97;
        
        if (abs(ysp) < 0.1)
            ysp = 0;
    }
    
    if (abs(xsp) < 0.8)
    {
        xsp += (face * 0.01);
        xsp = clamp(xsp, -0.8, 0.8);
    }
    
    if (sinmod < 1)
        sinmod += 0.01;
    
    t++;
    
    if (t >= 150 && ((y - 1) % 16) == 0)
    {
        with (o38_Mas)
            scrSfx(soundJelborShoot, 50, false, false);
        
        t = 0;
        var b = instance_create(x + (12 * face), y - 1, o38_Bullet10);
        b.direction = 90 - (90 * face);
        b.speed = 3.5;
        b.t = 270;
        b.sprite_index = s38_Bullet07;
        b.image_speed = 1/3;
        b.depth = -1;
    }
}

xx += xsp;
yy += (ysp + (ysin * sinmod));
y = round(yy);

if (face == -1)
    x = ceil(xx);
else
    x = floor(xx);

if (x < (camera_get_view_x(view_get_camera(0)) - 16) || x > (camera_get_view_x(view_get_camera(0)) + 384 + 16))
    instance_destroy();
