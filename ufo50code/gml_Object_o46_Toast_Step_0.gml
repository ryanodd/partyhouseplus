event_inherited();

if (state < 0)
    exit;

if (photoed)
    exit;

if (state == 0)
{
    xSpeed += 0.1;
    x += xSpeed;
    
    if (xSpeed > 0 && x > (xOrig - 8))
    {
        x = xOrig - 8;
        state = 9;
    }
}
else if (state == 10)
{
    if (photoed)
        photoed = false;
    
    if (t++ == 90)
    {
        t = 0;
        ySpeed = -4;
        y -= 16;
        sprite_index = s46_Toast;
        state++;
    }
}
else if (state == 11)
{
    ySpeed += 0.1;
    y += ySpeed;
    
    if (y > 224)
        instance_destroy();
}
else if (state == 20)
{
    if (photoed)
        photoed = false;
    
    if (t++ == 90)
    {
        t = 0;
        ySpeed = 4;
        y += 16;
        sprite_index = s46_Toast;
        state++;
    }
}
else if (state == 21)
{
    ySpeed -= 0.1;
    y += ySpeed;
    
    if (y < -8)
        instance_destroy();
}
