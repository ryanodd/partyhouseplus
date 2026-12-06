if (!stuck)
{
    if (team == RED)
        x += 8;
    else if (team == BLUE)
        x -= 8;
}
else if (verify(shieldOwner))
{
    if (team == RED)
        x = shieldOwner.x - 19;
    else if (team == BLUE)
        x = shieldOwner.x + 19;
    
    y = shieldOwner.y;
}

if (!stuck)
{
    var shield;
    
    if (team == RED)
        shield = scr02_GetUnit(x + 29, y + 13, o02__UnitBlue);
    else if (team == BLUE)
        shield = scr02_GetUnit(x + 2, y + 13, o02__UnitRed);
    
    if (verify(shield))
    {
        if (shield.type == RED_SHIELDMEN || shield.type == BLUE_SHIELDMEN)
        {
            if (shield.damage == 0)
            {
                stuck = true;
                shieldOwner = shield;
                image_index = 1;
            }
        }
    }
}

if (!stuck)
{
    var target;
    
    if (team == RED)
        target = scr02_GetUnit(x + 29, y + 13, o02__UnitBlue);
    else if (team == BLUE)
        target = scr02_GetUnit(x + 2, y + 13, o02__UnitRed);
    
    if (verify(target))
    {
        with (shooter)
            scr02_DoDamage(target, false);
        
        instance_destroy();
    }
}

if (!stuck)
{
    if (x < -32)
        instance_destroy();
    
    if (x > 384)
        instance_destroy();
}

if (stuck)
{
    stuckTimer--;
    
    if (stuckTimer == 0)
    {
        with (shooter)
        {
            if (promoted && extraAttack)
            {
                shootArrow = true;
                extraAttack = false;
            }
        }
        
        instance_destroy();
    }
}

if (team == RED)
    sprite_index = s02_Arrow;
else if (team == BLUE)
    sprite_index = s02_ArrowB;
