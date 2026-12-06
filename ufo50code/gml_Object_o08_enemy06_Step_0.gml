if (state == 0)
{
    if (speed > 0.75)
        speed *= 0.97;
    else
        speed = 0.75;
    
    if (direction == 0 && x >= -48)
    {
        x = -48;
        speed = 0;
        state++;
    }
    else if (direction == 180 && x <= 240)
    {
        x = 240;
        speed = 0;
        state++;
    }
}
else if (state == 1)
{
    if (t++ == 15)
    {
        with (o08_Mas)
            scrSfx(soundEnemyShotSide, 60);
        
        t = -5;
        var bul = instance_create(x + lengthdir_x(32, direction), y, o08_fBul02);
        bul.direction = direction;
        bul.speed = 3;
        bul.sprite_index = s08_fBul02;
        bul.image_xscale = image_xscale;
        
        if (step++ == 2)
        {
            t = 0;
            state++;
        }
    }
}
else if (state == 2)
{
    if (t++ == 80)
    {
        t = 0;
        state++;
    }
}
else if (state == 3)
{
    if (speed > -3)
        speed -= 0.05;
    else
        speed = -3;
}

if (x < -256 || x > (room_width + 256))
{
    instance_destroy();
    exit;
}

event_inherited();

if (tWarn++ >= 10)
    tWarn = 0;
