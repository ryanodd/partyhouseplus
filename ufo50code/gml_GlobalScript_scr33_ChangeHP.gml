function scr33_ChangeHP(arg0)
{
    with (o33_Game)
        damageThisTurn = true;
    
    if (poisoned && arg0 < 0)
    {
        hp = 0;
        exit;
    }
    
    if (arg0 > 0 && !lifeDrain)
    {
        poisoned = false;
        stunned = false;
        stunTimer = 0;
        showStun = false;
    }
    
    if (arg0 > 0 && hurtTotal > 0)
        hurtTotal = 0;
    else if (arg0 > 0 && hurtTotal > 0)
        hurtTotal = 0;
    
    if (arg0 > 0 && (arg0 + hp) > MAX_HEALTH)
        arg0 = MAX_HEALTH - hp;
    
    hp += arg0;
    hp = clamp(hp, 0, MAX_HEALTH);
    hurtTimer = 80;
    hurtTotal -= arg0;
    hurtDelta = 0;
    hurtX = x + radius;
    hurtY = y + radius;
}
