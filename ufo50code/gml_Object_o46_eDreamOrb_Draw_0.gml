event_inherited();

if (photoed || (tDraw > 0 && (tDraw % 10) > 2))
{
    for (var i = 0; i < 8; i++)
    {
        var iBar;
        
        if (i < ((life / lifeMax) * 8))
            iBar = 0;
        else
            iBar = 1;
        
        draw_sprite(s46_BossBar, 6 + iBar, (x - 16) + (4 * i), y + 16);
    }
}
