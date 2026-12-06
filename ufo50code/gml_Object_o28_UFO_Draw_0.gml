if (turboState == 1)
{
    if ((turboDly % 2) == 0)
    {
        for (var i = 14; i > 0; i -= 3)
            draw_sprite(sprite_index, image_index, xTurbo[i], yTurbo[i]);
    }
}

if (human)
{
    if (tSign > 0)
    {
        if (tSign > 30 || (tSign % 2) == 0)
        {
            if (global.language == global.LANG_JAPANESE)
                draw_sprite(s28_PSign, num + 2, x, y - 10);
            else
                draw_sprite(s28_PSign, num, x, y - 10);
        }
    }
}

event_inherited();

if (tPowerup > 0)
{
    if ((tPowerup % 3) == 0)
        scrSpriteColored(sprite_index, image_index, x, y, 1, 1, 16777215);
    
    if (powerupType == 0)
        draw_sprite(s28_Cannons, 0, x, y);
}

if (goalSign != -1)
{
    if ((goalSign % 3) != 0)
        draw_sprite(s28_Mark, 0, x, y - 11);
}

if (human)
{
    if (damaged > 0 || heal > 0)
    {
        for (var i = 0; i < 3; i++)
        {
            if (life == (i + 1) && heal >= 60)
            {
                if ((heal % 3) != 0)
                    draw_sprite(s28_hp, 12, (x - 4) + (5 * i), y - 10);
            }
            else if (life >= (i + 1))
            {
                draw_sprite(s28_hp, (myId * 2) + 1, (x - 4) + (5 * i), y - 10);
            }
            else
            {
                draw_sprite(s28_hp, myId * 2, (x - 4) + (5 * i), y - 10);
            }
        }
    }
}
