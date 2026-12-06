if (sprite_index == sVictory)
{
    draw_self();
    exit;
}

if (state == STATE_NORMAL)
{
    if ((tDamaged % 6) < 3)
    {
        if (dirTest == -1)
            draw_sprite_ext(sBtmIdle, sDir, x, y, sFace, 1, 0, c_white, 1);
        else
            draw_sprite_ext(sBtmRun[sDir], iBtm, x, y, sFace, 1, 0, c_white, 1);
        
        if (!firing)
            draw_sprite_ext(sTopIdle, sDir, x, y, sFace, 1, 0, c_white, 1);
        else
            draw_sprite_ext(sTopFire[sDir], iTop, x, y, sFace, 1, 0, c_white, 1);
    }
    
    exit;
}

if (state == STATE_TORNADO)
{
    if ((tRoll % 4) != 0)
        draw_sprite(sprite_index, image_index, x, y);
    
    exit;
}

if (state == STATE_DAMAGE_KNOCKBACK)
{
    draw_sprite_ext(sKnock, sDir, x, y, sFace, 1, 0, c_white, 1);
    exit;
}

if (state == STATE_FALLING)
{
    draw_sprite_ext(sKnock, sDir, x, y + yPit, sFace, 1, 0, c_white, 1);
    exit;
}

draw_self();
