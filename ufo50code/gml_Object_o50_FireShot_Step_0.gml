distCounter += speed;

if (distCounter >= 120)
    instance_destroy();

if (team == 1)
    enemyTeam = 2;
else
    enemyTeam = 1;

height = scr50_GetElevation(x, y);
var victim = scr50_GetUnit(bbox_left, bbox_top, bbox_right, bbox_bottom, enemyTeam, -1, true, 1);

if (!verify(victim))
    victim = scr50_GetUnit(bbox_left, bbox_top + 16, bbox_right, bbox_bottom + 16, enemyTeam, -1, true, 2);

if (verify(victim))
{
    if (victim.armor > 0 && victim.attackTimer == 0)
    {
        victim.armor -= damage;
        
        with (victim)
        {
            scrFlickerInit(id);
            hurtArmorTimer = 24;
        }
        
        with (o50_Game)
            stalemateTimer = 0;
        
        with (o50_Game)
            surpriseAttack = false;
    }
    else
    {
        victim.hp -= damage;
        
        with (victim)
        {
            scrFlickerInit(id);
            hurtTimer = 24;
        }
        
        with (o50_Game)
            stalemateTimer = 0;
        
        with (o50_Game)
            surpriseAttack = false;
    }
    
    instance_destroy();
}

victim = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, o50_Building, 0, 0);

if (verify(victim))
{
    victim.hp -= damage;
    
    with (victim)
    {
        scrFlickerInit(id);
        hurtTimer = 24;
    }
    
    with (o50_Game)
        stalemateTimer = 0;
    
    with (o50_Game)
        surpriseAttack = false;
    
    instance_destroy();
}

if (startHeight <= 1 && targetHeight <= 1 && height >= 2)
{
    with (o50_Game)
    {
    }
    
    instance_destroy();
}
