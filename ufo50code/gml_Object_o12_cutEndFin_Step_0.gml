if (sprite_index == s12_cutEndFin2)
{
    scrGetInput(0);
    
    if (fire1pressed || fire2pressed)
    {
        scrSetFont(global.fontDefault);
        scrExitToTitleScreen();
        
        with (o12_Player)
            instance_destroy();
        
        with (o12__Game)
            instance_destroy();
    }
}
