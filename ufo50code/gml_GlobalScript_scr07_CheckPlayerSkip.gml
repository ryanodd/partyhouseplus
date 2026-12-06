function scr07_CheckPlayerSkip()
{
    var _cutscene = false;
    
    with (o07_SaveShell)
    {
        if (sprite_index != s07_SaveShell)
            return true;
    }
    
    if (o07__Game.cutsceneActive > 0 || instance_exists(oDCut) || (o07__Game.tileFlicker > 0 && sprite_index != s07_pRespawn && sprite_index != s07_pTeleEnter && sprite_index != s07_pFace))
    {
        _cutscene = true;
    }
    else
    {
        with (o07_eBossBig)
        {
            if (state == -99)
                _cutscene = true;
        }
        
        with (o07_eBossFlip)
        {
            if (state == -99)
                _cutscene = true;
        }
        
        with (o07_eBossWiz)
        {
            if (state == -99)
                _cutscene = true;
        }
        
        with (o07_eBossHang)
        {
            if (state == -99)
                _cutscene = true;
        }
        
        with (o07_eBossX_Phase1)
        {
            if (state == -99)
                _cutscene = true;
        }
        
        with (o07_eBossX_Phase2)
        {
            if (state == -99)
                _cutscene = true;
        }
        
        with (o07_eBossX_Phase3)
        {
            if (state == -99)
                _cutscene = true;
        }
    }
    
    if (_cutscene)
    {
        invincibility = 1;
        hspd = 0;
        vspd = 0;
        
        if (on_ground)
            sprite_index = s07_pStand;
        else
            sprite_index = s07_pJump;
        
        var _frameCount = sprite_get_number(sprite_index);
        image_index = (image_index % (_frameCount / 3)) + (floor(_frameCount / 3) * (o07__Game.modSlot[0] == 2 && o07__Game.modSlot[3] == 2));
        return true;
    }
    
    if (o07__Game.alarm[1] > 0)
        return true;
    
    if (o07__Game.introPlaying != 0 && !place_meeting(x, y, o07_DoorIn))
    {
        sprite_index = s07_pTeleEnter;
        image_index = 0;
        return true;
    }
    
    if (instance_exists(oTextBox))
    {
        skipFrame = true;
        return true;
    }
    
    if (skipFrame)
    {
        skipFrame = false;
        return true;
    }
    
    if (dead)
    {
        invincibility = 999;
        blink = 999;
        flip = false;
        vspd = approach(vspd, 0, 0.2);
        hspd = approach(hspd, 0, 0.2);
        return true;
    }
    else if (tumbled > 0)
    {
        return true;
    }
    
    if (sprite_index == s07_pTeleExit || sprite_index == s07_pTeleEnter || sprite_index == s07_pWalkIn)
    {
        var _mult = 1;
        
        if (flip)
            _mult = -1;
        
        repeat (16)
        {
            if (!place_meeting(x, y + (1 * _mult), obj_floor) && !place_meeting(x, y + (1 * _mult), obj_jumpthru))
                y += _mult;
            else
                break;
        }
        
        image_speed = 0.2;
        scrInputClear();
        return true;
    }
    
    if (sprite_index == s07_pFace || sprite_index == s07_pRespawn)
    {
        if (respawnCount > 0)
        {
            if (respawnCount == respawnCountMax)
            {
                var _mult = 1;
                
                if (flip)
                    _mult = -1;
                
                repeat (16)
                {
                    if (!place_meeting(respawnPosX, y + (1 * _mult), obj_floor) && !place_meeting(respawnPosX, y + (1 * _mult), obj_jumpthru))
                        y += _mult;
                    else
                        break;
                }
            }
            
            if (sprite_index == s07_pRespawn && respawnCount == floor(respawnCountMax * 0.5))
            {
                image_index = min(image_index + 0.2, image_number - 1);
                
                if (image_index == (image_number - 1))
                    sprite_index = s07_pFace;
            }
            else
            {
                x = respawnPosX;
                y = respawnPosY;
                respawnCount--;
            }
            
            if (respawnCount == 0)
            {
                if (!verify(o07_eBossBig) && !verify(o07_eBossFlip) && !verify(o07_eBossHang) && !verify(o07_eBossWiz) && !verify(o07_eBossX_Phase1) && !verify(o07_eBossX_Phase2) && !verify(o07_eBossX_Phase3))
                    scr07_BGM(0);
                
                sprite_index = s07_pStand;
                var _frameCount = sprite_get_number(sprite_index);
                image_index = (image_index % (_frameCount / 3)) + (floor(_frameCount / 3) * (o07__Game.modSlot[0] == 2 && o07__Game.modSlot[3] == 2));
            }
            else if (respawnCount <= 30)
            {
                visible = true;
            }
        }
        
        return true;
    }
    
    if (instance_exists(oTextBox))
        return true;
    
    if (position_meeting(x, y, o07_SaveStation))
    {
        var _saveStation = instance_position(x, y, o07_SaveStation);
        
        if (_saveStation.doSave && (o07__Game.hpDraw != o07__Game.hpMax || o07__Game.cloneCount < o07__Game.cloneMax))
        {
            with (_saveStation)
            {
                if (o07__Game.hpDraw >= (o07__Game.hpMax - 1) || (o07__Game.hpDraw == o07__Game.hpMax && (other.respawnPosX != (x + 16) || other.respawnPosY != (y + 32) || o07__Game.cloneCount != o07__Game.cloneMax)))
                {
                    saveFreeze = 20;
                    event_user(0);
                }
            }
            
            with (o07__Game)
            {
                if (hp < hpMax || cloneCount < cloneMax)
                    scrSfx(soundSaveStationHeal, 80);
                
                hp = hpMax;
                cloneCount = cloneMax;
                showRefresh = true;
            }
            
            hspd = 0;
            vspd = 0;
            image_speed = 0;
            
            if (on_ground)
            {
                if (!holdLeft && !holdRight)
                    sprite_index = s07_pStand;
                else
                    sprite_index = s07_pRun;
            }
            else
            {
                sprite_index = s07_pJump;
            }
            
            image_index = (image_index % (sprite_get_number(sprite_index) / 3)) + (floor(sprite_get_number(sprite_index) / 3) * (o07__Game.modSlot[0] == 2 && o07__Game.modSlot[3] == 2));
            elecCount = 0;
            return true;
        }
        else if (_saveStation.saveFreeze > 0)
        {
            _saveStation.saveFreeze--;
            
            if (_saveStation.saveFreeze == 0)
                _saveStation.doSave = false;
            
            image_index = (image_index % (sprite_get_number(sprite_index) / 3)) + (floor(sprite_get_number(sprite_index) / 3) * (o07__Game.modSlot[0] == 2 && o07__Game.modSlot[3] == 2));
            return true;
        }
    }
    
    if (o07__Game.state == 100)
    {
        hspd = 0;
        vspd = 0;
        
        if (on_ground)
            sprite_index = s07_pStand;
        else
            sprite_index = s07_pJump;
        
        image_index = (image_index % (sprite_get_number(sprite_index) / 3)) + (floor(sprite_get_number(sprite_index) / 3) * (o07__Game.modSlot[0] == 2 && o07__Game.modSlot[3] == 2));
        return true;
    }
    
    if (o07__Game.state != 0)
    {
        var _is = 0.2;
        
        if (x != xprevious)
        {
            if (on_ground)
                sprite_index = s07_pRun;
            else
                sprite_index = s07_pJump;
        }
        else
        {
            sprite_index = s07_pStand;
            _is = 0;
        }
        
        var _frameCount = sprite_get_number(sprite_index);
        image_index = ((image_index + _is) % (_frameCount / 3)) + (floor(_frameCount / 3) * (o07__Game.modSlot[0] == 2 && o07__Game.modSlot[3] == 2));
        invincibility = 20;
        lookCount = 0;
        
        with (o07__EnemyShot)
            instance_destroy();
        
        return true;
    }
    
    if (stunned)
    {
        if (stunCount > 0)
            stunCount -= 1;
        else
            stunned = false;
        
        vspd = approach(vspd, S_MAX_V, S_GRAVITY);
        return true;
    }
    
    return false;
}
