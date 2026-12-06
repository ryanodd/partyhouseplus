if (mineTimer >= MINE_TIMER_WARNING)
    sprite_index = s30_LandmineArmed;
else
    sprite_index = s30_Landmine;

auraTimer++;

if (justPlaced)
{
    justPlaced--;
    depth = 100;
}
else
{
    depth = 500;
}
