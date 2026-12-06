if (scr07_CheckEnemyFreeze(true, true, false))
{
    if (o07_Player.sprite_index == s07_pRespawn || o07__Game.state == 1)
        state = -2;
    
    exit;
}

event_inherited();
hspeed = 0;
vspeed = 0;
hspd = 0;
vspd = 0;
depth = 150000;
scr07_BossXPhase3();
scr07_BossXRoom().update();

if (o07__Game.areaX != (o07__Game.screenWidth * 7) || o07__Game.areaWidth != (o07__Game.screenWidth * 3))
    exit;

y = clamp(y, o07__Game.areaY - 96, o07__Game.areaY + o07__Game.areaHeight + 96);
x = clamp(x, scr07_BossXRoom().leftLimit, scr07_BossXRoom().rightLimit);
