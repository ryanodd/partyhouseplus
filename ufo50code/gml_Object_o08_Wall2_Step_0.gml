if (d == 0)
    d = 1;
else
    d = 0;

if (t++ == 10)
{
    t = 0;
    step++;
    
    if (step < 0)
        exit;
    
    if (step > 4)
        step = 0;
    
    if (step == 0)
        z = 40;
    else if (step == 1)
        z = 32;
    else if (step == 2)
        z = 24;
    else if (step == 3)
        z = 16;
    else
        z = 8;
    
    depth = z;
}

if (d == 0)
    scr08_perspective();
