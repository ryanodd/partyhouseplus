with (o07_pDeadElec)
    instance_destroy();

with (oTextBox)
    instance_destroy();

with (o07_eHoming)
    instance_destroy();

with (o07_eFly)
{
    var _cont = false;
    
    with (o07_EnemyRespawner)
    {
        if (owner == other.id)
        {
            _cont = true;
            break;
        }
    }
    
    if (_cont)
        continue;
    
    instance_destroy();
}

scrCreateBulletRing(oFX_ExplosionSmall, x, y, 90, 10, 6);

with (o07__Game)
{
    muteBGM();
    scrSfx(soundPlayerExplode, 80);
    state = UnknownEnum.Value_m99;
    
    if (cloneCount > 0)
        alarm[11] = 100;
    else
        alarm[11] = 300;
    
    with (o07__iShield)
    {
        if (hasBeenCollected == 1)
        {
            hasBeenCollected = 0;
            
            for (var _i = 0; _i < ds_list_size(o07__Game.upgradeCollected); _i++)
            {
                var _poscheck = ds_list_find_value(o07__Game.upgradeCollected, _i);
                
                if (_poscheck[0] == x && _poscheck[1] == y)
                {
                    ds_list_delete(o07__Game.upgradeCollected, _i);
                    break;
                }
            }
            
            o07__Game.shields -= 1;
            o07__Game.hp -= 5;
            o07__Game.hpMax -= 5;
            
            if (!instance_place(x, y, o07__eAcid))
                visible = true;
        }
    }
    
    global.g07_totalDeathCount += 1;
    scrSaveGame(0);
}

instance_create(x, y, o07_ScreenFade);

enum UnknownEnum
{
    Value_m99 = -99
}
