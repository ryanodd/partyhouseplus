event_inherited();

if (state < 0)
    exit;

if (photoed)
{
    photoshift = true;
    exit;
}
else if (photoshift)
{
    xc = x - lengthdir_x(rsiz, rot);
    photoshift = false;
}

rot += 4;

if (rot > 259)
    rot -= 360;

xc -= speed;
x = xc + lengthdir_x(rsiz, rot);
y = yc + lengthdir_y(rsiz, rot);

if (state == 0)
{
    if (scr46_eEnter(dSpeed, 0.9) == 1)
        state++;
}
else if (state == 1)
{
    if (t++ == 8)
    {
        t = 0;
        
        if (shot < 3)
        {
            shot++;
            var bul = instance_create(x - 10, y, o46_eBullet1);
            bul.speed = 3;
            bul.direction = 180;
            bul.sprite_index = s46_eBullet5;
        }
        else
        {
            state++;
        }
    }
}
else if (state == 2)
{
    if (t < 90)
    {
        t++;
    }
    else
    {
        speed += 0.02;
        
        if (rsiz > 0)
            rsiz -= 0.1;
    }
}
