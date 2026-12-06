function scr12_InvAdd()
{
    var _item = argument[0];
    var _sound = -1;
    
    if (argument_count > 1)
        _sound = argument[1];
    
    var _SOUND_GET = 1;
    var _SOUND_BUY = 2;
    
    with (o12__Game)
    {
        for (var ti = 0; ti < invMax; ti++)
        {
            if (inv[ti] == "")
            {
                var _skipSlot = false;
                
                if (state == GAMESTATE_BATTLE)
                {
                    for (var tp = 0; tp < numPlayers; tp++)
                    {
                        if (party[tp].item != "" && party[tp].itemSlot == ti)
                        {
                            _skipSlot = true;
                            break;
                        }
                    }
                }
                
                if (!_skipSlot)
                {
                    if (_sound == _SOUND_GET)
                        scrSfx(soundGetItem, 60);
                    else if (_sound == _SOUND_BUY)
                        scrSfx(soundShopBuy, 60);
                    
                    inv[ti] = _item;
                    return true;
                }
            }
        }
    }
    
    return false;
}
