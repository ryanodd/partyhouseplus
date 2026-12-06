if (die && familiar == -4)
{
    draw_clear(global.palette[9]);
    scrSpriteColored(s24_PlayerDamage, 0, x, y, face, 1, 0);
    exit;
}

if (iframes > 0 && (iframes % 6) < 2)
    exit;

if (state >= 8)
{
    draw_sprite_ext(s24_PlayerDead, deathBounce, x, y, face, 1, 0, c_white, 1);
    exit;
}

if (state == 3)
{
    draw_sprite_ext(sBottom, iBottom, x, y + 24, face, 1, 0, c_white, 1);
    draw_sprite_ext(sTop, iTop, x, y + 6, face, 1, 0, c_white, 1);
}
else
{
    draw_sprite_ext(sBottom, iBottom, x, y + 16, face, 1, 0, c_white, 1);
    draw_sprite_ext(sTop, iTop, x, y, face, 1, 0, c_white, 1);
}

if (tChargeFx > 0)
{
    var yFx = y + 3;
    
    if (state == 3)
        yFx += 6;
    
    draw_sprite_ext(s24_FxCharge, ceil((4 - tChargeFx) / 2), x - (11 * face), yFx, face, 1, 0, c_white, 1);
}
