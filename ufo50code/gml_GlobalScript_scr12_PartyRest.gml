function scr12_PartyRest(arg0)
{
    var _mode = arg0;
    var _MODE_CHECK = 0;
    var _MODE_REST = 1;
    
    if (!instance_exists(o12__Game))
        exit;
    
    var _numPlayers = o12__Game.numPlayers;
    
    if (_mode == _MODE_CHECK)
    {
        var _canRest = false;
        
        for (var i = 0; i < _numPlayers; i++)
        {
            var _player = o12__Game.party[i];
            
            if (_player.hp < _player.hpMax || _player.sp < _player.spMax || _player.poisoned)
            {
                _canRest = true;
                break;
            }
        }
        
        return _canRest;
    }
    
    if (_mode == _MODE_REST)
    {
        for (var i = 0; i < _numPlayers; i++)
        {
            var _player = o12__Game.party[i];
            
            if (_player.hp <= 0)
                continue;
            
            _player.hp = _player.hpMax;
            _player.sp = _player.spMax;
            _player.poisoned = false;
        }
        
        return true;
    }
}
