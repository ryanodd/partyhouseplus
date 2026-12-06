with (oPlayer)
{
    if (!blinkToggle)
    {
        if (visible && !deathDrop)
            draw_sprite(s09_Shadow, 0, round(x), round(y));
    }
}

with (o09__npcDog)
{
    if (!blinkToggle)
    {
        if (visible && !deathDrop)
            draw_sprite(s09_Shadow, 0, round(x), round(y));
    }
}

with (o09__Item)
{
    if (!deathDrop)
    {
        if (!smallShadow)
            draw_sprite(s09_Shadow, 0, x, y);
        else
            draw_sprite(s09_ShadowSmall, 0, x, y);
    }
}

with (o09__eGrunt)
{
    var _drawShadow = true;
    
    if (state == -3)
        _drawShadow = false;
    else if (state == 1000)
        _drawShadow = false;
    else if (deathDrop)
        _drawShadow = false;
    else if (blinkToggle && type != ENEMY_BOMBER && type != ENEMY_UFO)
        _drawShadow = false;
    
    if (_drawShadow)
    {
        if (shadowBig)
            draw_sprite(s09_ShadowBig, 0, x, y);
        else
            draw_sprite(s09_Shadow, 0, x, y);
    }
}

with (o09_eSnailDrop)
    draw_sprite(s09_ShadowBig, 0, x, y + 28);

with (o09_Chandelier)
{
    if (!deathDrop)
    {
        if (state == 0)
            draw_sprite(s09_ShadowHuge, 0, x, y);
    }
}
