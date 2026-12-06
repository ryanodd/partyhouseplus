function scr07_PlayerFlipMods(arg0)
{
    if (arg0)
    {
        var _specialFlip = false;
        
        if (o07__Game.modSlot[UnknownEnum.Value_0] == 1)
        {
            with (o07__Game)
                scrSfx(soundPlayerFlipFlame, 40, false, false);
            
            _specialFlip = true;
            var _fWaveCount = 0;
            
            with (o07_pShot)
            {
                if (sprite_index == s07_pFireWave)
                    _fWaveCount++;
            }
            
            if (_fWaveCount < 4)
            {
                var obj = scrCreateBullet(o07_pShot, x - 10, y, 180, 0, 0, 6);
                obj.sprite_index = s07_pFireWave;
                obj.damage = 20;
                obj.image_angle = 180;
                obj.cancelBullets = true;
                obj.alarm[0] = 15;
                obj = scrCreateBullet(o07_pShot, x + 10, y, 0, 0, 0, 6);
                obj.sprite_index = s07_pFireWave;
                obj.damage = 20;
                obj.alarm[0] = 15;
                obj.cancelBullets = true;
            }
        }
        
        if (o07__Game.modSlot[UnknownEnum.Value_1] == 1)
        {
            with (o07__Game)
                scrSfx(soundPlayerFlipShadow, 40, false, false);
            
            _specialFlip = true;
            
            with (o07_pShadow)
                instance_destroy();
            
            var obj = instance_create(x, y, o07_pShadow);
            obj.faceLeft = faceLeft;
            obj.flip = flip;
        }
        
        if (o07__Game.modSlot[UnknownEnum.Value_2] == 1)
        {
            if (elecCount == 0)
            {
                _specialFlip = true;
                
                with (o07__Game)
                    scrSfx(soundPlayerFlipElec, 40, false, false);
                
                vspd = 0;
                elecCount = 180;
                sprite_index = s07_pElecField;
            }
            else
            {
                elecCount = max(elecCount - 60, 20);
            }
        }
        
        if (o07__Game.modSlot[UnknownEnum.Value_3] == 1 && flipped)
        {
            _specialFlip = true;
            
            with (o07__Game)
                scrSfx(soundPlayerFlipMeteor, 40, false, false);
            
            if (flip)
                vspd = 2;
            else if (!flip)
                vspd = -2;
        }
        
        return _specialFlip;
    }
    else
    {
        var _player = id;
        
        if (o07__Game.modSlot[UnknownEnum.Value_3] == 1 && flipped && !on_ground)
        {
            var _vspp = vspd;
            
            if (flip && vspd < 0)
                vspd = approach(vspd, -12, 1);
            else if (!flip && vspd > 0)
                vspd = approach(vspd, 12, 1);
            
            if ((abs(_vspp) div 4) != (abs(vspd) div 4))
            {
                with (instance_create(x, y, oFX_TimedSprite))
                {
                    sprite_index = _player.sprite_index;
                    image_index = _player.image_index + ((sprite_get_number(sprite_index) / 3) * 2);
                    
                    if (_player.flip)
                        image_yscale = -1;
                    
                    if (_player.faceLeft)
                        image_xscale = -1;
                    
                    alarm[0] -= scrIRandom(5);
                    flicker = true;
                    depth = o07_Player.depth + 2;
                }
                
                with (instance_create(x, y, oFX_TimedSprite))
                {
                    sprite_index = s07_pTorsoC;
                    image_index = _player.imgTorso;
                    
                    if (_player.flip)
                        image_yscale = -1;
                    
                    if (_player.faceLeft)
                        image_xscale = -1;
                    
                    alarm[0] -= scrIRandom(5);
                    flicker = true;
                    depth = o07_Player.depth + 2;
                }
            }
        }
    }
    
    return false;
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3
}
