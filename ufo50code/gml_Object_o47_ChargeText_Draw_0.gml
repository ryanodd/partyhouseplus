while (yy < 8)
{
    yy += 1;
    ysp = 0;
}

while (yy > (room_height - 8))
{
    yy += 1;
    ysp = 0;
}

if (!flash)
    draw_self();

step += 1;

if (step >= stepinterval)
{
    yy += ysp;
    xx += xsp;
    ysp *= 0.9;
    xsp *= 0.9;
    
    if (flashing)
    {
        if (abs(flash) != 1)
            flash -= sign(flash);
        else
            flash *= -1;
    }
    
    if (yy <= (ystart - 32))
        yy = ystart - 32;
    
    step = 0;
}

x = round(xx);
y = round(yy);
