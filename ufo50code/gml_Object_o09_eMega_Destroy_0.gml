if (!instance_exists(o09__Game))
    exit;

if (o09__Game.sector == 33 && o09__Game.state >= 0 && o09__Game.state < 300 && !o09__Game.survivalMode)
{
    if (hp < 1)
        o09__Game.bossDied = true;
    
    scr09_EndStage();
    
    with (o09__eGrunt)
    {
        if (state < -1)
        {
            instance_create(x, y, o09_PlayerHit);
            hp = 0;
        }
    }
}

event_inherited();
