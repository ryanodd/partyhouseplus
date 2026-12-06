if (state == -1)
{
    if (instance_find(object_index, 0) == id)
    {
        t = 0;
        state = 0;
        
        for (i = 1; i < instance_number(object_index); i++)
        {
            var oKara = instance_find(object_index, i);
            oKara.t = -(i * 33);
            oKara.state = 0;
        }
    }
}

if (state == 0)
{
    if (t++ == 10)
    {
        t = 0;
        ySpeed = -1.7;
        image_index = 1;
        state++;
    }
}
else if (state == 1)
{
    ySpeed += 0.1;
    y += ySpeed;
    
    if (y >= yy)
    {
        y = yy;
        image_index = 0;
        state++;
    }
}
else if (state == 2)
{
    if (t++ == 10)
    {
        t = 0;
        ySpeed = -4.03;
        image_index = 1;
        state++;
    }
}
else if (state == 3)
{
    ySpeed += 0.1;
    y += ySpeed;
    
    if (ySpeed > 0.8)
    {
        image_index = 2;
        state++;
    }
}
else if (state == 4)
{
    xSpeed = sin(degtorad(sine)) * 1.08;
    x += xSpeed;
    sine += 4.12;
    
    if (sine > 360)
        sine -= 360;
    
    if (ySpeed > 0.4)
        ySpeed -= 0.02;
    else
        ySpeed = 0.4;
    
    y += ySpeed;
    
    if (y >= yy)
    {
        x = xx;
        sine = 93;
        xSpeed = 0;
        y = yy;
        image_index = 0;
        state = 0;
    }
}
