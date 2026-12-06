event_inherited();

if (stepped)
{
    if (!sndTrig)
    {
        sndTrig = true;
        scrSfx(sfx_switch01, 65);
    }
    
    sprite_index = s15_BombPlatPressed;
}
