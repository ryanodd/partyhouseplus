if (instance_exists(o01_Game))
{
    with (o01_Game)
    {
        var livesDraw = max(0, numLives);
        
        if (state == 0)
            livesDraw++;
        
        scrSetFont(global.fontTall);
        draw_text(other.x + 8, other.y - 8, livesDraw);
        scrSetFont(global.fontDefault);
    }
}
