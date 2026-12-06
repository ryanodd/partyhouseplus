if (verify(o41_Game))
{
    if (o41_Game.blackScreen)
        scrFillScreen(0);
    
    if (o41_Game.whiteScreen)
    {
        draw_set_alpha(0.5);
        scrFillScreen(global.palette[9]);
        draw_set_alpha(1);
    }
}

depth = 10;
