distCounter += speed;

if (distCounter >= 240)
    instance_destroy();

if (team == 1)
    enemyTeam = 2;
else
    enemyTeam = 1;

height = scr50_GetElevation(x, y);
var victim = scr50_GetUnit(x - 4, y - 2, x + 4, y + 4, enemyTeam, -1, true, 1);

if (!instance_exists(victim))
    victim = scr50_GetUnit(x - 4, (y - 2) + 16, x + 4, y + 4 + 16, enemyTeam, -1, true, 2);

if (instance_exists(victim))
{
    if (victim.armor > 0 && victim.attackTimer == 0)
    {
        with (o50_Game)
        {
            mute(soundArcherAttack);
            scrSfx(soundArrowHitShield, 10, false, false);
        }
        
        with (victim)
        {
            scrFlickerInit(id);
            hurtArmorTimer = 24;
        }
        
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

victim = collision_rectangle(x - 4, y - 4, x + 4, y + 4, o50_Building, 0, 0);

if (instance_exists(victim))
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
