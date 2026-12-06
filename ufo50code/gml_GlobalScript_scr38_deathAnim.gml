function scr38_deathAnim(arg0, arg1)
{
    var _fxType = arg0;
    var _soundOn = arg1;
    var _sfxNum = scrChoose(0, 1, 2);
    
    if (_fxType < 0)
        exit;
    
    x = round(x);
    y = round(y);
    
    if (_fxType == 10)
    {
        if (_soundOn)
        {
            with (o38_Mas)
            {
                if (gameMode == MODE_OVERWORLD)
                    scrSfx(soundEnemyDie2, 61);
                else if (gameMode == MODE_CAVE)
                    scrSfx(soundEnemyDie1, 60);
            }
        }
        
        instance_create(x, y, o38_FxCluster);
    }
    else if (_fxType == 11)
    {
        if (_soundOn)
        {
            with (o38_Mas)
                scrSfx(soundEnemyDie2, 61);
        }
        
        var dfx = instance_create(x, y, o38_FxCluster);
        dfx.xVar = 18;
        dfx.yVar = 8;
        dfx.stepMax = 6;
    }
    else if (_fxType == 12)
    {
        if (_soundOn)
        {
            with (o38_Mas)
                scrSfx(soundEnemyDie2, 61);
        }
        
        var dfx = instance_create(x, y, o38_FxCluster);
        dfx.xVar = 8;
        dfx.yVar = 18;
        dfx.stepMax = 6;
    }
    else if (_fxType == 13)
    {
        if (_soundOn)
        {
            with (o38_Mas)
                scrSfx(soundEnemyDie3[_sfxNum], 62);
        }
        
        var dfx = instance_create(x, y, o38_FxCluster);
        dfx.xVar = 18;
        dfx.yVar = 18;
        dfx.stepMax = 6;
    }
    else if (_fxType == 14)
    {
        if (_soundOn)
        {
            with (o38_Mas)
                scrSfx(soundEnemyDie3[_sfxNum], 62);
        }
        
        var dfx = instance_create(x, y, o38_FxCluster);
        dfx.xVar = 18;
        dfx.yVar = 26;
        dfx.stepMax = 6;
    }
    else if (_fxType == 15)
    {
        if (_soundOn)
        {
            with (o38_Mas)
                scrSfx(soundEnemyDie3[_sfxNum], 62);
        }
        
        var dfx = instance_create(x, y, o38_FxCluster);
        dfx.xVar = 26;
        dfx.yVar = 18;
        dfx.stepMax = 6;
    }
    else if (_fxType == 16)
    {
        if (_soundOn)
        {
            with (o38_Mas)
                scrSfx(soundEnemyDie3[_sfxNum], 62);
        }
        
        var dfx = instance_create(x, y, o38_FxCluster);
        dfx.xVar = 26;
        dfx.yVar = 26;
        dfx.stepMax = 8;
    }
    else if (_fxType == 17)
    {
        if (_soundOn)
        {
            with (o38_Mas)
                scrSfx(soundProjectileExplode[_sfxNum], 62);
        }
        
        scrFX(sFX_ExplosionBig, 0.5, x, y);
    }
    else if (_fxType == 19)
    {
        if (_soundOn)
        {
            with (o38_Mas)
                scrSfx(soundEnemyDie1, 60);
        }
        
        scrFX(s38_ExplosionSmall, 0.5, x, y);
    }
    else if (_fxType == 30)
    {
        var dfx = instance_create(x, y, o38_eeDie);
        dfx.sprite_index = s38_eeJumper;
        dfx.image_index = 4;
        dfx.face = killDir;
        dfx.dAnim = 12;
    }
    else if (_fxType == 31)
    {
        with (o38_Mas)
            scrSfx(soundCocoonDie, 62);
        
        var dfx = instance_create(x + 16, y + 24, o38_FxCluster);
        dfx.xVar = 18;
        dfx.yVar = 26;
        dfx.stepMax = 10;
        dfx = instance_create(x, y, o38_eeDie);
        dfx.sprite_index = s38_eeCocoon;
        dfx.image_index = 2;
        dfx.xsp = 0;
        dfx.ysp = 0;
        dfx.ygrav = 0;
        dfx.tMax = 60;
        dfx.dAnim = -1;
    }
    else if (_fxType == 32)
    {
        var dfx = instance_create(x, y, o38_eeDie);
        dfx.sprite_index = s38_eeRunner;
        dfx.image_index = 4;
        dfx.face = killDir;
        dfx.dAnim = 10;
    }
    else if (_fxType == 33)
    {
        with (o38_Mas)
            scrSfx(soundAirbotDie, 62);
        
        var dfx = instance_create(x, y, o38_eeDie);
        dfx.sprite_index = s38_eeAirbot;
        dfx.image_index = 4;
        dfx.xsp = 0;
        dfx.ysp = 2.5;
        dfx.ygrav = 0;
        dfx.face = killDir;
        dfx.dAnim = -1;
    }
    else if (_fxType == 34)
    {
        if (_soundOn)
        {
            with (o38_Mas)
                scrSfx(soundEnemyDie3[_sfxNum], 62);
        }
        
        scrFX(s38_ExplosionSmall, 0.5, x, y);
        scrFX(s38_ExplosionSmall, 0.5, xbody[1], ybody[1]);
        scrFX(s38_ExplosionSmall, 0.5, xbody[3], ybody[3]);
    }
    else if (_fxType == 35)
    {
        with (o38_Mas)
            scrSfx(soundUrtDie, 62);
        
        var dfx = instance_create(x, y, o38_FxCluster);
        dfx.xVar = 18;
        dfx.yVar = 18;
        dfx.stepMax = 6;
        
        for (var i = 0; i < 3; i++)
        {
            for (var j = 8; j > 0; j--)
            {
                dfx = instance_create(xleg[i][j], yleg[i][j], o38_eeDie);
                dfx.sprite_index = s38_eeUrtLeg;
                dfx.image_index = scrChoose(0, 1);
                dfx.xsp = scrRandomRange(0.1, 1);
                dfx.ysp = scrRandomRange(-2, -1);
                dfx.face = scrChoose(-1, 1);
                dfx.dAnim = -1;
            }
        }
    }
    else if (_fxType == 36)
    {
        with (o38_Mas)
            scrSfx(soundBotlorDie, 62);
        
        var dfx = instance_create(x, y + 16, o38_FxCluster);
        dfx.img = sFX_ExplosionBig;
        dfx.xVar = 32;
        dfx.yVar = 40;
        dfx.stepMax = 6;
    }
    else if (_fxType == 37)
    {
        var dfx = instance_create(x, y, o38_eeDie);
        dfx.sprite_index = s38_eeJelbor;
        dfx.image_index = 2;
        dfx.face = killDir;
        dfx.dAnim = 13;
    }
    else if (_fxType == 38)
    {
        with (o38_Mas)
            scrSfx(soundRotondoDie, 62);
        
        var dfx = instance_create(x, y, o38_eeDie);
        dfx.sprite_index = s38_eeRotondo;
        dfx.image_index = 4;
        dfx.xsp = 0.5;
        dfx.ysp = -1;
        dfx.ygrav = 0.05;
        dfx.tMax = 60;
        dfx.face = killDir;
        dfx.dAnim = 15;
    }
}
