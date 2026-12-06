with (o31_Card)
{
    if (state == 1)
        draw_sprite(s31_Card, 10, x, y);
}

with (o31_eBomb)
{
    if (state == 0)
        draw_sprite(s31_Shadow, 0, x, yy + 3);
}

with (o31_pBomb)
{
    if (state == 0)
        draw_sprite(s31_Shadow, 0, x, yy + 3);
}

with (o31_eBullet9)
{
    if (!lock)
        draw_sprite(s31_Shadow, 1, x, y + yoff);
}

with (o31_eHopper)
{
    if (state == 1)
        draw_sprite(s31_Shadow, 1, x + 8, yy + 12);
}

with (o31_eGnome)
{
    if (state == 10 || state == 21)
        draw_sprite(s31_Shadow, 2, x, yy + 12);
}

with (o31_eRocket)
{
    if (state == 2)
        draw_sprite(s31_eRocket, 2, x, y);
}

with (o31_eHove1)
{
    if (shadow)
        draw_sprite(s31_Shadow, 2, x, yy + 28);
}

with (o31_eNecrom)
{
    if (state > 1 && state != 10 && state != 11 && state != 12)
        draw_sprite(s31_Shadow, 3, x, yy + 32);
}

with (o31_eBook)
    draw_sprite(s31_Shadow, 1, x, y + 8);

with (o31_eElfazarHum)
{
    if (state < 50)
    {
        draw_sprite(s31_ShadowBig, 0, x, y + 40);
    }
    else
    {
        draw_sprite(s31_Shadow, 3, x, y + 48);
        draw_sprite(s31_Shadow, 3, xPhantom, y + 48);
    }
}

with (o31_ePorkrat)
{
    if (state == 0 || state == 20)
        draw_sprite(s31_Shadow, 1, x, (y - yOff) + 10);
}

with (o31_Player)
{
    if (state == 0 || state == 5 || state == 6)
        draw_sprite(sShadow, 0, x, y);
}

with (o31_PlayerBubble)
    draw_sprite(sShadow, 0, x, y);
