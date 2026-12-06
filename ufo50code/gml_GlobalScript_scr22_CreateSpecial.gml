function scr22_CreateSpecial(arg0, arg1, arg2, arg3)
{
    var obj = -4;
    var _num = arg0;
    var _x = arg1;
    var _y = arg2;
    var _faceDir = arg3;
    
    if (_num == 0)
    {
        scrSfx(sfx_toss00, 55);
        obj = instance_create(_x + (32 * _faceDir), _y, o22_iShuriken);
        
        if (_faceDir == LEFT)
            obj.direction = point_direction(obj.x, obj.y, o22_PlayerL.x, o22_PlayerL.y);
        else
            obj.direction = point_direction(obj.x, obj.y, o22_PlayerR.x, o22_PlayerR.y);
    }
    else if (_num == 1)
    {
        scrSfx(sfx_slash01, 55);
        obj = instance_create(_x + (32 * _faceDir), _y, o22_iCaltrop);
        obj.speed = 3;
    }
    else if (_num == 2)
    {
        slashing = 0;
        scrSfx(sfx_chain00, 55);
        obj = instance_create(_x + (32 * _faceDir), _y, o22_iChainHook);
        obj.image_xscale = _faceDir;
        obj.direction = point_direction(obj.x, obj.y, o22_Ball.x, o22_Ball.y);
        
        if (faceDir == LEFT)
        {
            if (obj.direction < 90 || obj.direction > 270)
                obj.direction = 180;
        }
        else if (obj.direction > 90 && obj.direction < 180)
        {
            obj.direction = 0;
        }
        else if (obj.direction < 270 && obj.direction >= 180)
        {
            obj.direction = 0;
        }
        
        obj.owner = id;
        
        with (o22_Ball)
            stopped = 4;
    }
    else if (_num == 3)
    {
        slashing = 0;
        
        with (o22_Slash)
        {
            if (slashFrom == other.id)
                instance_destroy();
        }
        
        scrSfx(sfx_magic01, 55);
        var _f = 1;
        
        for (var i = 1; i < (8 + ((ammo - 1) * 3)); i++)
        {
            _f += (_f * 0.5);
            obj = instance_create(_x + (24 * _faceDir) + (16 * _faceDir * i), _y, o22_iFarStrike);
            
            with (obj)
            {
                delay = (i - 1) * 3;
                faceDir = _faceDir;
            }
            
            obj = instance_create(_x + (40 * _faceDir) + (16 * _faceDir * i), _y, o22_iFarStrike);
            
            with (obj)
            {
                delay = ((i - 1) * 3) + 5;
                faceDir = _faceDir;
            }
        }
    }
    else if (_num == 4)
    {
        scrSfx(sfx_toss00, 55);
        obj = instance_create(_x + (32 * _faceDir), _y, o22_iKunai);
    }
    else if (_num == 5)
    {
        scrSfx(sfx_bonk00, 55);
        obj = instance_create(_x + (32 * _faceDir), _y, o22_iBomb);
        obj.speed = 2;
        obj.vspeed = scrRandomRange(-2, 2);
    }
    else
    {
        scrSfx(sfx_toss00, 55);
        obj = instance_create(_x + (32 * _faceDir), _y, o22_iShuriken);
        
        if (_faceDir == LEFT)
            obj.direction = point_direction(obj.x, obj.y, o22_PlayerL.x, o22_PlayerL.y);
        else
            obj.direction = point_direction(obj.x, obj.y, o22_PlayerR.x, o22_PlayerR.y);
    }
    
    if (obj != -4)
        obj.faceDir = _faceDir;
    
    return obj;
}
