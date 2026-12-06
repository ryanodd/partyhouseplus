if (!instance_exists(o09__Game))
    exit;

if (o09__Game.sector == 33 && o09__Game.state >= 0 && o09__Game.state < 300)
{
    muteBGM();
    
    with (o09__Game)
        scrSfx(soundSmeckMutate[2], 70);
    
    sprite_index = s09_eSmeckMut3;
    alarm[1] = 120;
}
