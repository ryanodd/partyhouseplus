var xc = 32;
var yc = 16;
draw_sprite_ext(s31_mgSidebar, 0, 0, 0, 1, 1, 0, c_white, 1);
draw_sprite_ext(s31_mgSidebar, 0, 384, 0, -1, 1, 0, c_white, 1);

if (state == 0)
{
    if (t >= 20 && (t % 20) < 15)
    {
        scrSetFont(global.fontTall);
        scrStringDrawCE(192, 96, "mg_get_ready", 4);
        scrSetFont(global.fontDefault);
    }
}

if (state >= 10 && !global.g31_cheat)
{
    draw_sprite(s31_mgCoin, 0, xc + 32, yc);
    draw_sprite(s31_mgBar, 0, xc + 24, yc + 16);
    
    if (prize < 3)
    {
        if (state < 90)
        {
            if (coinFlash < 4)
            {
                if (prize == 0)
                    draw_sprite(s31_mgBarCoin, 1, xc + 35, yc + 69);
                else if (prize == 1)
                    draw_sprite(s31_mgBarCoin, 1, xc + 35, yc + 49);
                else
                    draw_sprite(s31_mgBarCoin, 1, xc + 35, yc + 21);
            }
        }
    }
    
    for (var i = 0; i < coinCount; i++)
        draw_sprite(s31_mgBarCoin, 0, xc + 35, (yc + 77) - (4 * i));
}

if (state == 91)
{
    if (prize == 0 || global.g31_cheat)
    {
        scrSetFont(global.fontTall);
        scrStringDrawCE(192, 96, "mg_too_bad", 4);
        scrSetFont(global.fontDefault);
    }
    else
    {
        scrSetFont(global.fontTall);
        scrStringDrawCE(192, 96, "mg_bonus", 4);
        scrSetFont(global.fontDefault);
    }
    
    if (tResults < 55 && !global.g31_cheat)
    {
        if (global.numPlayers == 1)
        {
            var stringLife = "X" + string(max(global.g31_life[0], 0));
            draw_sprite(s31_HudLife2, 0, 176, 112);
            draw_text(192, 120, stringLife);
        }
        else
        {
            var stringLife = "X" + string(max(global.g31_life[0], 0));
            draw_sprite(s31_HudLife2, 0, 160, 112);
            draw_text(176, 120, stringLife);
            stringLife = "X" + string(max(global.g31_life[1], 0));
            draw_sprite(s31_HudLife2, 1, 192, 112);
            draw_text(208, 120, stringLife);
        }
    }
}

if (!global.g31_cheat)
{
    if (!(tPrize > 0 && (tPrize % 8) < 4))
    {
        for (var i = 0; i < prizePool; i++)
            draw_sprite(s31_mgPrize, 0, 48 + (16 * i), 200);
    }
    
    for (var i = 0; i < global.g31_ticket; i++)
        draw_sprite(s31_TicketSmall, 0, 320 - (16 * i), 200);
}

if (state == 92)
    draw_clear_alpha(c_black, 1);
