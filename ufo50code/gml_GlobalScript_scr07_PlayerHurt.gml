function scr07_PlayerHurt(arg0, arg1)
{
    var _other = arg0;
    var _damage = arg1;
    
    if (o07__Game.state != 0)
        exit;
    
    if (sprite_index == s07_pFace || sprite_index == s07_pRead || sprite_index == s07_pRespawn || sprite_index == s07_pWalkIn || sprite_index == s07_pTeleEnter || sprite_index == s07_pTeleExit)
        exit;
    
    var _offensiveFlip = (sprite_index == s07_pElecField && !_other.immuneToElec) || (o07__Game.modSlot[UnknownEnum.Value_3] == 1 && flipped && !on_ground && !_other.immuneToGrav);
    
    if (o07__Game.hp > 0 && invincibility == 0 && _damage != 0 && !instance_exists(oTextBox) && !_offensiveFlip)
    {
        with (oTextBox)
            instance_destroy();
        
        if (!o07__Game.debugOn)
        {
            if (o07__Game.modSlot[UnknownEnum.Value_0] == 2)
            {
                _damage = floor(_damage / 2);
                
                if (modLoad[UnknownEnum.Value_1] >= o07__Game.modLimit)
                {
                    _damage = ceil((ceil(_damage * 2) + ceil(_damage * 0.5)) / 5) * 5;
                    
                    repeat (3)
                        scrCreateBullet(oFX_ExplosionSmall, x, y, scrRandom(360), -1, -1, 2);
                }
            }
            
            o07__Game.hp -= _damage;
        }
        
        trace("HIT!");
        
        if (o07__Game.hp > 0)
        {
            with (o07__Game)
                scrSfx(soundPlayerDamage, 40, false, false);
            
            invincibility = 60;
            blink = 60;
            flipped = false;
            alarm[11] = 1;
            
            if (_other.bounce)
            {
                if (!on_ground)
                {
                    if (flip)
                        vspd = 3;
                    else
                        vspd = -3;
                }
                
                if (_other.x > x)
                    hspd = -4;
                else
                    hspd = 4;
            }
        }
        else
        {
            trace("DEAD!");
            scr07_PlayerDie(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108, 1);
        }
    }
    else if (_offensiveFlip)
    {
        with (_other.id)
        {
            if (invincibility == 0)
            {
                if (sprite_index == s07_pElecField)
                {
                    hp -= 10;
                    invincibility = 10;
                    blink = 10;
                }
                else
                {
                    hp -= 50;
                    invincibility = 30;
                    blink = 30;
                }
                
                alarm[11] = 1;
            }
        }
    }
    
    if (_other.destroyOnImpact)
        _other.hp = 0;
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_3 = 3
}
