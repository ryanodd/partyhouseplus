if (hp < 1 && state != -99)
{
    blink = 280;
    alarm[11] = 1;
    alarm[2] = 1;
    invincibility = 9999;
    moveCount = 280;
    state = -99;
    
    with (o07__EnemyShot)
        instance_destroy();
    
    with (o07_eElec)
    {
        if (x > o07__Game.areaX && x < (o07__Game.areaX + o07__Game.areaWidth) && y > o07__Game.areaY && y < (o07__Game.areaY + o07__Game.areaHeight))
            instance_destroy();
    }
    
    with (o07_eElecGen)
    {
        if (x > o07__Game.areaX && x < (o07__Game.areaX + o07__Game.areaWidth) && y > o07__Game.areaY && y < (o07__Game.areaY + o07__Game.areaHeight))
            instance_destroy();
    }
}

if (active)
    o07__Game.bossHP = hp;
