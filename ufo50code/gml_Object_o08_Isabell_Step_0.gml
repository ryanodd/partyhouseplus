if (state == 0)
{
    if (abs(xsp) > 2)
        xsp *= 0.97;
    
    if (instance_exists(dad))
    {
        if (x > (dad.x + 128))
        {
            x += xsp;
        }
        else
        {
            image_index = 1;
            state++;
        }
    }
}
else if (state == 1)
{
    if (instance_exists(dad))
    {
        if (x < ((dad.x + 128) - 16))
        {
            xsp += 0.05;
            image_index = 2;
        }
        else if (x > (dad.x + 128 + 16))
        {
            xsp -= 0.05;
            image_index = 0;
        }
        else
        {
            xsp *= 0.97;
            image_index = 1;
        }
        
        xsp = clamp(xsp, -2, 2);
    }
    
    x += xsp;
}

sine = scrWrap(sine + 5, 360);
y += (dsin(sine) * 1);

if (tThrust++ >= 6)
{
    tThrust = 0;
    tfx = instance_create(xP, yP + 4, oUFOThruster);
    tfx.depth = depth + 1;
}

if (shoot)
{
    if (t++ >= 5)
    {
        t = 0;
        
        if (step < 3 && instance_exists(dad))
        {
            var bul = instance_create(x, y, o08_IsabellShot);
            bul.depth = depth + 1;
            bul.direction = point_direction(x, y, dad.x, dad.y);
            bul.speed = point_distance(x, y, dad.x, dad.y) / 35;
        }
        
        if (step++ >= 8)
            step = 0;
    }
}

scr08_perspective();
