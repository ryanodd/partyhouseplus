function scr28_Damage()
{
    if (damaged != 0)
        exit;
    
    life--;
    
    if (life > 0)
    {
        if (human || tHumanHurt > 0)
        {
            mute(sfx_laser00);
            scrSfx(sfx_damage01, 50);
        }
        
        tSign = 0;
        damaged = 90;
        flash = true;
    }
    else
    {
        scrSfx(sfx_die02, 75);
        scrFX(sUFOExplode, 1, x, y);
        
        if (human)
            scrFFrame(10);
        
        with (slash)
            instance_destroy();
        
        instance_destroy();
        exit;
    }
}
