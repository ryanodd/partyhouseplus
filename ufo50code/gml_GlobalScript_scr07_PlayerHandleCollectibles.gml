function scr07_PlayerHandleCollectibles()
{
    if (sprite_index == s07_pFace || sprite_index == s07_pRead || sprite_index == s07_pRespawn || sprite_index == s07_pWalkIn || sprite_index == s07_pTeleEnter || sprite_index == s07_pTeleExit || instance_exists(oTextBox) || !instance_exists(o07__Game) || dead)
        exit;
    
    if (place_meeting(x, y, o07__Item))
    {
        var _modCollected = false;
        var _collectOkay = false;
        var _collectObj = instance_place(x, y, o07__Item);
        var _stringID = "";
        
        if (_collectObj.hasBeenCollected)
            exit;
        
        switch (_collectObj.object_index)
        {
            case o07__iModFire:
                _stringID = "item_mod_heat";
                o07__Game.modSlot[0] = 99;
                _modCollected = true;
                _collectOkay = true;
                break;
            
            case o07__iModMulti:
                _stringID = "item_mod_multi";
                o07__Game.modSlot[1] = 99;
                _modCollected = true;
                _collectOkay = true;
                break;
            
            case o07__iModPulse:
                _stringID = "item_mod_pulse";
                o07__Game.modSlot[2] = 99;
                _modCollected = true;
                _collectOkay = true;
                break;
            
            case o07__iModForce:
                _stringID = "item_mod_force";
                o07__Game.modSlot[3] = 99;
                _modCollected = true;
                _collectOkay = true;
                break;
            
            case o07__iShield:
                with (o07__Game)
                    scrSfx(soundGetItem, 80);
                
                with (_collectObj.id)
                {
                    hasBeenCollected = true;
                    visible = false;
                }
                
                o07__Game.shields += 1;
                o07__Game.hp += 5;
                o07__Game.hpMax += 5;
                
                with (o07__Game)
                {
                    var _pos;
                    _pos[0] = _collectObj.x;
                    _pos[1] = _collectObj.y;
                    _pos[2] = room;
                    var _doAdd = true;
                    
                    for (var i = 0; i < ds_list_size(upgradeCollected); i++)
                    {
                        if (@@array_get@@(ds_list_find_value(upgradeCollected, i), 0) == _pos[0] && @@array_get@@(ds_list_find_value(upgradeCollected, i), 1) == _pos[1])
                        {
                            _doAdd = false;
                            break;
                        }
                    }
                    
                    if (_doAdd)
                        ds_list_add(upgradeCollected, _pos);
                }
                
                for (var i = 0; i < ds_list_size(o07__Game.upgradeCollected); i++)
                    trace($"    {ds_list_find_value(o07__Game.upgradeCollected, i)}");
                
                _stringID = "item_shield";
                _collectOkay = true;
                break;
            
            case o07__iStabilizer:
                with (o07__Game)
                    scrSfx(soundGetItem, 80);
                
                o07__Game.modLimit += 1;
                scr07_CollectMajorUpgrade(_collectObj.id, true);
                _stringID = "item_stabilizer";
                _collectOkay = true;
                break;
            
            case o07__iClone:
                with (o07__Game)
                    scrSfx(soundGetItem, 80);
                
                o07__Game.cloneMax += 1;
                o07__Game.cloneCount += 1;
                scr07_CollectMajorUpgrade(_collectObj.id, o07__Game.currArea != 0);
                _stringID = "item_clone";
                _collectOkay = true;
                break;
            
            case o07__iCode:
                with (o07__Game)
                {
                    tBgm = 60;
                    codes[_collectObj.type] = 1;
                    scrSfx(soundGetCode, 80);
                }
                
                with (_collectObj)
                {
                    collected = true;
                    instance_destroy();
                }
                
                _stringID = "item_keycode";
                _collectOkay = true;
                break;
        }
        
        if (_collectOkay)
        {
            skipFrame = true;
            imgFreeze = image_index;
            
            if (_modCollected)
            {
                with (o07__Game)
                    scrSfx(soundGetMod, 80);
                
                with (scrDrawTextBoxEx(0, 76, 384, 48, -1000, scrString(_stringID), scrString("item_equip"), ""))
                    alignCenter = true;
                
                scrWin(global.GARDEN_WIN);
                
                if (_collectObj.object_index == o07__iModFire)
                {
                    with (o07__Game)
                    {
                        if (missionCurr <= 1)
                        {
                            missionCurr = 1;
                            missionTextID = "mission_mods_1";
                            missionText = scrString(missionTextID);
                        }
                    }
                }
                else
                {
                    event_user(2);
                }
                
                scr07_CollectMajorUpgrade(_collectObj.id, true);
            }
            else
            {
                with (scrDrawTextBoxString(0, 92, 384, 32, -1000, _stringID))
                    alignCenter = true;
            }
        }
    }
}
