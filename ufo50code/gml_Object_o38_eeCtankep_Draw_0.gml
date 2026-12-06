if (!init)
    exit;

if (!scrOnScreenEx(32))
    exit;

for (i = 0; i < 4; i++)
{
    if (dflash == 1)
        scrSpriteColored(sprite_index, 3, xbody[i], ybody[i], 1, 1, 16777215);
    else
        draw_sprite(sprite_index, 3, xbody[i], ybody[i]);
}

event_inherited();

if (t > 250 && (t % 3) != 0)
    draw_sprite(s38_Bullet10, 0, xshot, yshot);
