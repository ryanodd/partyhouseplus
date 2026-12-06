if (!instance_exists(o09__Game))
    exit;

if (setSprite)
    exit;

setSprite = true;

if (player == 0)
{
    if (o09__Game.p1_type == 0)
    {
        if (o09__Game.p1_hp < 1)
            sprite_index = s09_pJayGhost;
        else
            sprite_index = s09_pJayWalk;
    }
    else if (o09__Game.p1_type == 1)
    {
        if (o09__Game.p1_hp < 1)
            sprite_index = s09_pCatGhost;
        else
            sprite_index = s09_pCatWalk;
    }
    else if (o09__Game.p1_type == 2)
    {
        if (o09__Game.p1_hp < 1)
            sprite_index = s09_pVictorGhost;
        else
            sprite_index = s09_pVictorWalk;
    }
    else if (o09__Game.p1_type == 3)
    {
        if (o09__Game.p1_hp < 1)
            sprite_index = s09_pAmyGhost;
        else
            sprite_index = s09_pAmyWalk;
    }
}
else if (o09__Game.p2_type == 0)
{
    if (o09__Game.p2_hp < 1)
        sprite_index = s09_pJayGhost;
    else
        sprite_index = s09_pJayWalk;
}
else if (o09__Game.p2_type == 1)
{
    if (o09__Game.p2_hp < 1)
        sprite_index = s09_pCatGhost;
    else
        sprite_index = s09_pCatWalk;
}
else if (o09__Game.p2_type == 2)
{
    if (o09__Game.p2_hp < 1)
        sprite_index = s09_pVictorGhost;
    else
        sprite_index = s09_pVictorWalk;
}
else if (o09__Game.p2_type == 3)
{
    if (o09__Game.p2_hp < 1)
        sprite_index = s09_pAmyGhost;
    else
        sprite_index = s09_pAmyWalk;
}
