function scr12_MenuBack()
{
    var _sel = argument[0];
    var _substate = argument[1];
    var _pageReset = argument[2];
    var _sfxPlay = true;
    
    if (argument_count > 3)
        _sfxPlay = argument[3];
    
    if (_sfxPlay)
        scrSfx(soundMenuSubExit, 50);
    
    if (_sel >= 0)
        sel = _sel;
    
    substate = _substate;
    
    if (_pageReset)
        invPage = 0;
    
    skipFrame = true;
    scrInputClear();
}
