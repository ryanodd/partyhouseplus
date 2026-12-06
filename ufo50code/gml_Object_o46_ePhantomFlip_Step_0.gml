event_inherited();

if (state < 0)
    exit;

if (photoed == true)
    exit;

sine += 3;

if (sine > 360)
    sine -= 360;

ySpeed = sin(degtorad(sine)) * sinePow;
yy += ySpeed;

if (state == 0)
{
    if (!flonk)
    {
        x = camera_get_view_x(view_get_camera(0)) - 16;
        flonk = true;
    }
    
    y = yy;
    
    if (t++ == 90)
    {
        t = 0;
        fake = instance_create(x, y, o46_ePhantomFake);
        fake.dad = id;
        y = camera_get_view_y(view_get_camera(0)) - 16;
        image_speed = 0.5;
        state++;
    }
    else
    {
        var pp = scr46_ClosestPlayer(x, y);
        
        if (verify(pp))
        {
            if (x > (pp.x - 72) || tAgr++ == 300)
            {
                if (x < (pp.x - 16))
                    direction = round(point_direction(x, y, pp.x, pp.y) / 10) * 10;
                else
                    direction = 0;
                
                sinePow = 0.5;
                sprite_index = s46_ePhantomAngry;
                image_speed = 0.2;
                state = 10;
            }
        }
    }
}
else if (state == 1)
{
    if (t++ == 10)
    {
        t = 0;
        image_speed = 0;
        image_index = 1;
        state++;
    }
}
else if (state == 2)
{
    if (t++ == (90 + tExtra))
    {
        t = 0;
        tExtra = 0;
        image_speed = 0.5;
        state++;
    }
}
else if (state == 3)
{
    if (t++ == 10)
    {
        t = 0;
        image_speed = 0;
        image_index = 0;
        
        with (fake)
            instance_destroy();
        
        fake = -1;
        state = 0;
    }
}
else if (state == 10)
{
    x += lengthdir_x(1.5, direction);
    yy += lengthdir_y(1.5, direction);
    y = yy;
}

if (state > 0 && state < 10)
{
    if (fake != -1)
    {
        fake.x = x;
        fake.y = yy;
    }
}

x += spdScroll;
