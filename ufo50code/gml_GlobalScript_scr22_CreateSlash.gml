function scr22_CreateSlash(arg0, arg1, arg2, arg3, arg4)
{
    var obj = -4;
    var _num = arg0;
    var _slashType = arg1;
    var _x = arg2;
    var _y = arg3;
    var _faceDir = arg4;
    
    if (_num == 4)
        _range = 24;
    else
        _range = 32;
    
    obj = instance_create(_x + (_faceDir * _range), _y, o22_Slash);
    
    if (_slashType)
    {
        var soundLevel = 60;
        
        if (sfxEmphasis)
            soundLevel += 1;
        
        if (_num == 0)
        {
            scrSfx(sfx_slash08, soundLevel);
            obj.sprite_index = s22_SlashFire;
            obj.image_yscale = -1;
        }
        else if (_num == 1)
        {
            scrSfx(sfx_slash09, soundLevel);
            obj.sprite_index = s22_KnifeFire;
        }
        else if (_num == 2)
        {
            scrSfx(sfx_slash10, soundLevel);
            obj.sprite_index = s22_Slash2Fire;
        }
        else if (_num == 3)
        {
            scrSfx(sfx_slash11, soundLevel);
            obj.sprite_index = s22_StrikeFire;
        }
        else if (_num == 4)
        {
            scrSfx(sfx_elec00, soundLevel);
            obj.sprite_index = s22_BladeFire;
        }
        else if (_num == 5)
        {
            scrSfx(sfx_stab01, soundLevel);
            obj.sprite_index = s22_SpearFire;
        }
    }
    else
    {
        var soundLevel = 30;
        
        if (sfxEmphasis)
            soundLevel += 20;
        
        if (_num == 0)
        {
            scrSfx(sfx_slash03, soundLevel);
            obj.image_yscale = -1;
        }
        else if (_num == 1)
        {
            scrSfx(sfx_slash04, soundLevel);
            obj.sprite_index = s22_Knife;
        }
        else if (_num == 2)
        {
            scrSfx(sfx_slash05, soundLevel);
            obj.sprite_index = s22_Slash2;
        }
        else if (_num == 3)
        {
            scrSfx(sfx_slash06, soundLevel);
            obj.sprite_index = s22_Strike;
        }
        else if (_num == 4)
        {
            scrSfx(sfx_slash07, soundLevel);
            obj.sprite_index = s22_Blade;
        }
        else if (_num == 5)
        {
            scrSfx(sfx_stab00, soundLevel);
            obj.sprite_index = s22_Spear;
        }
    }
    
    obj.faceDir = _faceDir;
    obj.slashFrom = id;
    obj.xOff = _faceDir * _range;
    obj.z = z;
    obj.slashType = _slashType;
    slashType = _slashType;
    return obj;
}
