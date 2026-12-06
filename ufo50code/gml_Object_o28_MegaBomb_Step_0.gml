if (t++ >= tt)
{
    t = 0;
    
    if (tt == 90)
        tt = 60;
    else if (tt == 60)
        tt = 50;
    else if (tt == 50)
        tt = 40;
    else if (tt == 40)
        tt = 30;
    else if (tt == 30)
        tt = 16;
    else if (tt == 16)
        tt = 8;
    else if (tt == 10)
        tt = 4;
    else
        tt = 4;
}

if (t == 0)
    image_index = 1;
else if (t == 2)
    image_index = 0;

x += xsp;
y += ysp;

if (abs(xsp) > 0.01)
    xsp *= 0.95;
else
    xsp = 0;

if (abs(ysp) > 0.01)
    ysp *= 0.95;
else
    ysp = 0;

xsp = clamp(xsp, -1.5, 1.5);
ysp = clamp(ysp, -1.5, 1.5);

if (!instance_exists(dad))
    instance_destroy();
