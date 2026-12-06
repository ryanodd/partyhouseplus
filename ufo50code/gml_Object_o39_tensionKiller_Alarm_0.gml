if (state != 3)
{
    if (walkToggle)
        y -= 1;
    else
        y += 1;
    
    walkToggle = !walkToggle;
}

if (state != 3)
    alarm[0] = 60;
else if (state == 4)
    alarm[0] = 20;
