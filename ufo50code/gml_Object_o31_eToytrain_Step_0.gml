depth = -((y + 4) - camera_get_view_y(view_get_camera(0)));

if (!init)
{
    init = true;
    state = 1;
    
    for (var i = 5; i > 0; i--)
    {
        car[i] = instance_create(x + (16 * face), y, o31_eToytrain);
        car[i].init = true;
        car[i].passive = true;
        car[i].num = i;
        car[i].invincible = 2;
        car[i].t = -20 * i;
        
        if ((i % 2) == 0)
            car[i].image_index = 4;
        else
            car[i].image_index = 7;
        
        if (i < 5)
            car[i].carNext = car[i + 1];
        else
            car[i].dropRate = 100;
    }
    
    carNext = car[1];
    num = 0;
}

if (state == 0)
{
    if (t++ >= 0)
        state++;
}

if (state == 1)
{
    x += (spd * face);
    
    if (t++ >= 80)
    {
        t = 0;
        dir = 90 - (90 * face);
        state++;
    }
}
else if (state == 2)
{
    if (step < 8)
    {
        if (t++ >= 60)
        {
            t = 0;
            image_index = 1 - (dirs[step] * face);
            
            if (passive)
            {
                if ((num % 2) == 0)
                    image_index += 3;
                else
                    image_index += 6;
            }
            
            dir = (90 - (90 * face)) + (dirs[step] * 45);
            step++;
        }
    }
    
    x += lengthdir_x(spd, dir);
    y += lengthdir_y(spd, dir);
}

if (state > 0)
{
    if (tt++ == 24)
        tt = 0;
    
    if (tt == 0)
        y++;
    else if (tt == 6)
        y--;
}

var _xview = camera_get_view_x(view_get_camera(0));

if ((face == 1 && x > (_xview + 336 + 32)) || (face == -1 && x < ((_xview + 48) - 32)))
    instance_destroy();
