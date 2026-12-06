function scr12_PartySwitch(arg0, arg1)
{
    var _slot1 = arg0;
    var _slot2 = arg1;
    var _char1 = party[_slot1];
    var _char2 = party[_slot2];
    
    if (_slot1 == _slot2)
        return false;
    
    if (_char1.hp < 1 || _char2.hp < 1)
        return false;
    
    for (var i = 0; i < numPlayers; i++)
    {
        obj = party[i];
        tx[i] = obj.x;
        ty[i] = obj.y;
        tdir[i] = obj.dir;
    }
    
    party[_slot1] = _char2;
    party[_slot2] = _char1;
    obj0 = party[0];
    obj0.following = -4;
    obj0.partyID = 0;
    
    for (var i = 0; i < numPlayers; i++)
    {
        obj = party[i];
        obj.x = tx[i];
        obj.y = ty[i];
        obj.dir = tdir[i];
        
        if (i > 0)
        {
            obj2 = party[i - 1];
            obj.following = obj2;
            obj2.followedBy = obj.id;
        }
        
        if (i == 3)
            obj.followedBy = -4;
        
        party[i] = obj.id;
        obj.partyID = i;
        party[i].depth = 100 + i;
    }
    
    return true;
}
