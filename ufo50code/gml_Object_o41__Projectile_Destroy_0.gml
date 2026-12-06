if (scr41_OnScreen(id) && deathSprite != -4)
{
    if (impactSfxType == 1)
    {
        with (o41_Game)
            scrSfx(soundExplosionSmall[scrChoose(0, 1, 2)], 60, false, false);
    }
    
    scrFX(deathSprite, deathImageSpeed, x + deathXShift, y + deathYShift);
}
