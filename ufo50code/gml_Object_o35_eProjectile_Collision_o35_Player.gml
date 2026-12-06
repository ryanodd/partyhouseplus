if (alarm[0] == -1)
{
    if (scr35_PlayerHit(attackPow, attackStam, other.id) && other.mainBody)
    {
        if (isBurning)
            o35_Game.isBurning += isBurning;
        
        if (isPoisoned)
            o35_Game.isPoisoned += isPoisoned;
    }
}
