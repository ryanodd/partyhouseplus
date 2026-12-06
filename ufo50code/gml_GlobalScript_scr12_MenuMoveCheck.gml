function scr12_MenuMoveCheck()
{
    var _options = argument[0];
    var _wrap = argument[1];
    var _selPrev = sel;
    var _sfxPlay = 1;
    
    if (argument_count > 2)
        _sfxPlay = argument[2];
    
    if (pressUp)
        sel--;
    else if (pressDown)
        sel++;
    
    if (!_wrap)
        sel = clamp(sel, 0, _options);
    else if (sel < 0)
        sel = _options;
    else if (sel > _options)
        sel = 0;
    
    if (sel != _selPrev)
    {
        if (_sfxPlay == 1)
            scrSfx(soundMenuNavi, 30);
        else if (_sfxPlay == 2)
            scrSfx(soundBattleTargetNavi, 30);
    }
}
