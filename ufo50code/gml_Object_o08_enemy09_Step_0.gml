if (drawdly == true)
    drawdly = false;

if (state == 0)
{
    if (t++ == 60)
    {
        t = 0;
        x = xWarp;
        y = yWarp;
        
        if (instance_exists(oPlayer))
        {
            direction = point_direction(x, y, oPlayer.x, oPlayer.y);
            direction = scrQuantize(direction, 15);
        }
        else
        {
            direction = scrIRandom(23) * 15;
        }
        
        speed = 0.5;
        
        with (warn)
            instance_destroy();
        
        state = 1;
    }
}
else if (state == 1)
{
    if (t++ == 240)
    {
        t = 0;
        state = 2;
    }
}
else if (state == 2)
{
    speed += 0.01;
}

if (x < -192 || x > (room_width + 192) || y < -128 || y > (room_height + 128))
{
    instance_destroy();
    exit;
}

img += 0.1;
img = scrWrap(img, 2);
event_inherited();
image_index = img;
