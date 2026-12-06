if (scr07_CheckEnemyFreeze(true, true, false))
{
    if (o07_Player.sprite_index == s07_pRespawn || o07__Game.state == 1)
        state = -2;
    
    if (o07__Game.state == UnknownEnum.Value_m99)
    {
        state = 1;
        moveCount = 30;
        wallPull = -4;
        grabHand = -4;
        grabPlayer = false;
        image_speed = 0;
        
        with (o07_eBossX_TentacleArm)
            instance_destroy();
    }
    
    exit;
}

event_inherited();

if (!on_ground)
{
    if (!flip)
        vspd = approach(vspd, S_MAX_V, S_GRAVITY);
    else
        vspd = approach(vspd, -S_MAX_V, S_GRAVITY);
    
    exit;
}

scr07_BossXPhase2();
scr07_BossXRoom().update();

enum UnknownEnum
{
    Value_m99 = -99
}
