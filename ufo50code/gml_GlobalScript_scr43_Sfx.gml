function scr43_Sfx()
{
    var _sfx = argument[0];
    var _playerPri = argument[1];
    var _teammatePri = argument[2];
    var _aiPri = argument[3];
    var _loop = false;
    var _dominant = true;
    
    if (argument_count > 4)
        _loop = argument[4];
    
    if (argument_count > 5)
        _dominant = argument[5];
    
    if (controller && _playerPri > 0)
        scrSfx(_sfx, _playerPri, _loop, _dominant);
    else if (teammate.controller && _teammatePri > 0)
        scrSfx(_sfx, _teammatePri, _loop, _dominant);
    else if (_aiPri > 0)
        scrSfx(_sfx, _aiPri, _loop, _dominant);
}
