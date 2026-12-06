if (sprite_index == s45_cutEndFin2)
{
    scrGetInput(0);
    
    if (fire1pressed || fire2pressed)
    {
        scrExitToTitleScreen();
        
        with (o45__Game)
            instance_destroy();
    }
}
