if (!init)
{
    ySpear = y + (24 * pos);
    spear = instance_create(x, ySpear, o24__eBulletPar);
    spear.deletable = false;
    spear.dest = false;
    spear.sprite_index = sprite_index;
    spear.image_speed = 0;
    spear.image_index = 1;
    spear.depth = depth + 1;
    
    for (var i = 0; i < 2; i++)
    {
        trigger[i] = instance_create(xTrigger[i], yTrigger[i], o24_SpearTrapSwitch);
        trigger[i].dad = id;
        
        if (i == 0)
        {
            if (pos == -1)
                trigger[i].state = 0;
            else
                trigger[i].state = 1;
        }
        else if (pos == -1)
        {
            trigger[i].state = 1;
        }
        else
        {
            trigger[i].state = 0;
        }
        
        trigger[i].image_index = trigger[i].state;
    }
    
    init = true;
}

if (state == 5)
{
    if (!instance_exists(spear))
        exit;
    
    spear.y = y + (24 * pos);
    
    if (t++ < 15)
    {
        spear.y += scrIRandomRange(0, 2) * pos;
    }
    else
    {
        with (o24_Mas)
            scrSfx(soundSpearTrapMove, 52);
        
        t = 0;
        pos *= -1;
        state = 10;
    }
}
else if (state == 10)
{
    if (!instance_exists(spear))
        exit;
    
    with (spear)
    {
        var enemy = instance_place(x, y, o24_eFool);
        
        if (enemy)
        {
            scr24_eDamage(99, enemy, 90 - (enemy.face * 90));
            scrFX(s24_FxHit, 0.5, x, y);
        }
    }
    
    if (step == 0)
        ysp += (pos * 0.5);
    else
        ysp -= (pos * 1);
    
    ysp = clamp(ysp, -6, 6);
    ySpear += ysp;
    
    if (ysp < 0)
        spear.y = ceil(ySpear);
    else
        spear.y = floor(ySpear);
    
    if (step == 0)
    {
        if ((pos == -1 && ySpear < (y - 12)) || (pos == 1 && ySpear > (y + 12)))
            step++;
    }
    else if ((pos == -1 && ysp > 0 && ySpear > (y - 24)) || (pos == 1 && ysp < 0 && ySpear < (y + 24)))
    {
        ySpear = y + (24 * pos);
        spear.y = ySpear;
        ysp = 0;
        step = 0;
        state++;
    }
}
else if (state == 11)
{
    if (t++ >= 15)
    {
        t = 0;
        
        if (preTrigger == trigger[0])
        {
            if (instance_exists(trigger[1]))
            {
                trigger[1].state = 1;
                trigger[1].image_index = 1;
            }
        }
        else if (instance_exists(trigger[0]))
        {
            trigger[0].state = 1;
            trigger[0].image_index = 1;
        }
        
        state = 0;
    }
}
