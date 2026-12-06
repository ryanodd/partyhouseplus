if (hp < 1 && state != -99)
{
    muteBGM();
    
    with (o07__Game)
        scrSfx(soundBossExplode, 80);
    
    blink = 280;
    alarm[11] = 1;
    alarm[2] = 1;
    invincibility = 9999;
    moveCount = 280;
    state = -99;
    
    with (o07_eFly)
        instance_destroy();
    
    with (o07_eDropper)
        instance_destroy();
    
    with (o07__EnemyShot)
        instance_destroy();
    
    with (o07_eElecVert)
        instance_destroy();
    
    with (o07_eElec)
        instance_destroy();
}

if (active)
    o07__Game.bossHP = hp;
