if (scrOnScreenEx(0))
{
    scrSfx(sfx_die02, 71);
    
    for (var i = 0; i < 3; i++)
        scrFX(sFX_ExplosionBig, 0.5, x + scrIRandomRange(-16, 16), y + scrIRandomRange(-32, 32));
}
