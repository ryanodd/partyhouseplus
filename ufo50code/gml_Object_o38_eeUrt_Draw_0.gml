if (!init)
    exit;

for (var i = 0; i < 3; i++)
{
    for (var j = 8; j > 0; j--)
    {
        if (dflash)
            scrSpriteColored(s38_eeUrtLeg, ((i + j) % 2) + limg, xleg[i][j], yleg[i][j], 1, 1, 16777215);
        else
            draw_sprite(s38_eeUrtLeg, ((i + j) % 2) + limg, xleg[i][j], yleg[i][j]);
    }
}

event_inherited();
