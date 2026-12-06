function scr24_eDamage(arg0, arg1, arg2)
{
    var _weaponId = id;
    var _attDir = scrWrap(arg2, 360);
    var _attFace = -1;
    
    if (_attDir < 90 || _attDir > 270)
        _attFace = 1;
    
    var _enemy = arg1;
    var _enemyIndex = _enemy.object_index;
    
    if (_enemy.invincible == 1)
    {
        with (o24_Mas)
            scrSfx(soundEnemyNoDamage, 35, false, false);
        
        if (_enemyIndex == o24_eLordDrone)
            _enemy.xsp2 += _attFace;
        
        exit;
    }
    
    if (_weaponId != _enemy.weaponIdp)
    {
        with (o24_Mas)
            scrSfx(soundEnemyDamage, 35, false, false);
        
        with (_enemy)
        {
            weaponIdp = _weaponId;
            
            if (life > arg0)
            {
                dflash = 1;
                life -= arg0;
                
                if (_enemyIndex == o24_eCloud)
                {
                    knockDir = round(_attDir / 30) * 30;
                    knockSpd = 4;
                }
                else if (_enemyIndex == o24_ePlant)
                {
                    pushback = _attFace * -30;
                }
                else if (_enemyIndex == o24_ePatroid)
                {
                    life = 99;
                    invincible = 2;
                    dangerous = false;
                    sprite_index = s24_ePatroidDead;
                    depth = 10;
                    state = 1;
                }
                else if (_enemyIndex == o24_eSpirit)
                {
                    xsp += lengthdir_x(2, _attDir);
                    ysp += lengthdir_y(2, _attDir);
                }
            }
            else
            {
                _enemy.shotKilled = true;
                var fx = instance_create(x, y, o24_eDead);
                fx.type = deathType;
                fx.eId = eId;
                fx.itemValue = itemValue;
                fx.itemChance = itemChance;
                fx.specialBonusItem = specialBonusItem;
                fx.dir = _attFace;
                
                switch (deathType)
                {
                    case 0:
                        scrFX(sFX_WhiteHit, 0.5, x, y);
                        break;
                    
                    case 2:
                        with (o24_Mas)
                            scrSfx(soundDeathType2, 70);
                        
                        break;
                    
                    case 3:
                        with (o24_Mas)
                            scrSfx(soundDeathType3[other.eId], 40, false, false);
                        
                        break;
                    
                    case 6:
                        with (o24_Mas)
                            scrSfx(soundDeathType6, 40, false, false);
                        
                        break;
                    
                    case 7:
                        with (o24_Mas)
                            scrSfx(soundDeathType7, 80);
                        
                        break;
                }
                
                switch (_enemyIndex)
                {
                    case o24_eCloud:
                        fx.sprite_index = s24_eCloudDead;
                        break;
                    
                    case o24_eFool:
                        if (_enemy.type == 0)
                            fx.sprite_index = s24_eFoolDead;
                        else
                            fx.sprite_index = s24_eFoolBDead;
                        
                        fx.xF[0] = 4;
                        fx.yF[0] = 12;
                        fx.xF[1] = -4;
                        fx.yF[1] = 4;
                        fx.xF[2] = 4;
                        fx.yF[2] = -4;
                        fx.xF[3] = -4;
                        fx.yF[3] = -12;
                        break;
                    
                    case o24_ePlant:
                        fx.flash = 2;
                        fx.node = 4;
                        fx.xF[0] = 6;
                        fx.yF[0] = 12;
                        fx.xF[1] = -6;
                        fx.yF[1] = 4;
                        fx.xF[2] = 6;
                        fx.yF[2] = -4;
                        fx.xF[3] = -6;
                        fx.yF[3] = -12;
                        
                        for (var i = 0; i < 4; i++)
                        {
                            fx.xNode[i] = xNode[i];
                            fx.yNode[i] = yNode[i];
                            fx.sNode[i] = s24_ePlantStem;
                        }
                        
                        break;
                    
                    case o24_eSiner:
                        fx.sprite_index = s24_eSinerDead;
                        fx.face = face;
                        fx.t = 30;
                        fx.ysp = 0.5;
                        var _wavetest = 0;
                        
                        for (var i = 0; i < 4; i++)
                        {
                            if (instance_exists(_enemy.siner[i]))
                                _wavetest++;
                        }
                        
                        if (_wavetest == 1)
                        {
                            fx.itemValue = 2;
                            fx.itemChance = 100;
                        }
                        
                        break;
                    
                    case o24_eTroll:
                        fx.sprite_index = s24_eTrollDead;
                        fx.ysp = -5;
                        fx.face = face;
                        break;
                    
                    case o24_eSpewer:
                        fx.sprite_index = s24_eSpewerDead;
                        fx.t = 30;
                        break;
                    
                    case o24_eNest:
                        fx.sprite_index = s24_eNestDead;
                        fx.t = 90;
                        fx.face = face;
                        break;
                    
                    case o24_eMonkey:
                        fx.xsp = _attFace;
                        fx.ysp = -5;
                        fx.sprite_index = s24_eMonkeyDead;
                        break;
                    
                    case o24_eBorkus:
                        fx.sprite_index = s24_eBorkusDead;
                        fx.ysp = -5;
                        fx.face = face;
                        break;
                    
                    case o24_eFrogBig:
                        fx.sprite_index = s24_eFrogBigDead;
                        fx.xsp = _attFace;
                        fx.ysp = -5;
                        break;
                    
                    case o24_eBrute:
                        fx.sprite_index = s24_eBruteDead;
                        fx.t = 90;
                        break;
                    
                    case o24_eTriyeHead:
                        fx.flash = 2;
                        fx.node = 4;
                        fx.xF[0] = 6;
                        fx.yF[0] = 12;
                        fx.xF[1] = -6;
                        fx.yF[1] = 4;
                        fx.xF[2] = 6;
                        fx.yF[2] = -4;
                        fx.xF[3] = -6;
                        fx.yF[3] = -12;
                        
                        for (var i = 0; i < 4; i++)
                        {
                            fx.xNode[i] = xNode[i];
                            fx.yNode[i] = yNode[i];
                            fx.sNode[i] = s24_eTriyeNeck;
                        }
                        
                        break;
                    
                    case o24_eBat:
                        fx.sprite_index = s24_eBatDead;
                        fx.t = 30;
                        fx.ysp = 0.5;
                        fx.face = face;
                        break;
                    
                    case o24_eBounce:
                        fx.sprite_index = s24_eBounceDead;
                        fx.face = face;
                        break;
                    
                    case o24_eWinger:
                        fx.sprite_index = s24_eWingerDead;
                        fx.ysp = -5;
                        fx.face = face;
                        break;
                    
                    case o24_eSlasher:
                        fx.sprite_index = s24_eSlasherDead;
                        fx.ysp = -5;
                        fx.face = face;
                        break;
                    
                    case o24_eTossa:
                        fx.sprite_index = s24_eTossaDead;
                        fx.face = face;
                        break;
                    
                    case o24_eSnip:
                        fx.sprite_index = s24_eSnipDead;
                        fx.t = 90;
                        break;
                    
                    case o24_eSpirit:
                        fx.sprite_index = s24_eSpiritDead;
                        fx.face = face;
                        break;
                    
                    case o24_eGoruk:
                        fx.sprite_index = s24_eGorukDead;
                        fx.t = 150;
                        fx.ysp = 0.2;
                        break;
                    
                    case o24_eKarda:
                        fx.sprite_index = s24_eKardaDead;
                        fx.xsp = _attFace;
                        fx.ysp = -5;
                        break;
                    
                    case o24_eDripper:
                        fx.sprite_index = s24_eDripperDead;
                        fx.t = 30;
                        break;
                    
                    case o24_eLordSpawn:
                        fx.sprite_index = s24_eLordSpawnDead;
                        fx.t = 15;
                        fx.ysp = -2;
                        break;
                    
                    case o24_eLord:
                        fx.sprite_index = s24_eLordDead;
                        
                        with (o24_Mas)
                            tScreenShake = 10;
                        
                        break;
                }
                
                if (scoreValue != 0)
                    global.g24_score += scoreValue;
                
                instance_destroy();
            }
        }
    }
}
