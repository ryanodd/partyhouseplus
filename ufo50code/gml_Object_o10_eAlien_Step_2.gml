if (state != 0)
    o10_Game.alienHP = hp;

if (hp <= 0)
{
    o10_Game.alienHP = 0;
    
    if (dying == 0 || ((dying % 15) == 0 && scrIRandomRange(0, 1) == 0))
        scrSfx(sfx_explosion02, 70);
    
    if (dying++ < 120)
    {
        hspeed = 0;
        vspeed = 0;
        state = -1;
        
        if ((dying % 3) == 0)
            scrFX(sFX_ExplosionSmall, 0.3, x + scrIRandomRange(-24, 24), y + scrIRandomRange(-24, 24));
    }
    else
    {
        with (o10_Game)
        {
            muteBGM();
            scrSfx(sfx_explosion02, 70);
            bgmState = BGM_STATE_AFTERMATH;
        }
        
        repeat (3)
            scrFX(sFX_ExplosionBig, 0.3, x + scrIRandomRange(-16, 16), y + scrIRandomRange(-16, 16));
        
        for (var i = 0; i < 8; i += 1)
        {
            with (instance_create(x + lengthdir_x(16, i * 45), y + lengthdir_y(16, i * 45), oFX_Delay))
            {
                alarm[0] = i * 3;
                createSpr = sFX_WhiteBall;
            }
            
            with (instance_create(x + lengthdir_x(8, -i * 45), y + lengthdir_y(8, -i * 45), oFX_Delay))
            {
                alarm[0] = i * 2;
                createSpr = sFX_WhiteBall;
            }
        }
        
        var percentCompletion = 0;
        percentCompletion += 5;
        percentCompletion += (o10_Game.fuelTanksMax - 4);
        percentCompletion += o10_Game.torpRange;
        percentCompletion += o10_Game.collectedEggs;
        percentCompletion += (3 * o10_Game.bossWins);
        percentCompletion += (2 * o10_Game.has_missileSys);
        percentCompletion += (2 * o10_Game.has_radarSys);
        percentCompletion += (2 * o10_Game.has_busterSys);
        percentCompletion += (2 * o10_Game.has_chargeSys);
        percentCompletion += (2 * o10_Game.has_fuelSys);
        percentCompletion += (2 * o10_Game.has_armorSys);
        percentCompletion += (2 * o10_Game.has_boostSys);
        percentCompletion += (2 * o10_Game.has_lightSys);
        percentCompletion += (2 * o10_Game.has_drillSys);
        percentCompletion += (2 * o10_Game.has_aimSys);
        
        if (percentCompletion >= 100)
        {
            scrWin(global.CHERRY_WIN);
            o10_Game.state = 104;
        }
        else
        {
            scrWin(global.GOLD_WIN);
            o10_Game.state = 100;
        }
        
        instance_destroy();
        
        with (o10__Enemy)
            instance_destroy();
        
        with (o10__EnemyShot)
            instance_destroy();
    }
}
