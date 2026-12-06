if (!instance_exists(oTextBox))
{
    if (activate && o12__Game.numPlayers >= 4)
    {
        scrDrawTextBoxSplit(scrString("fire_01"));
        activate = false;
    }
    else if (activate)
    {
        var str;
        
        if (type == PTYPE_COWBOY)
            str = scrString("pdesc_01");
        else if (type == PTYPE_SHAMAN)
            str = scrString("pdesc_02");
        else if (type == PTYPE_DOCTOR)
            str = scrString("pdesc_03");
        else if (type == PTYPE_MONK)
            str = scrString("pdesc_04");
        else if (type == PTYPE_SNIPER)
            str = scrString("pdesc_05");
        else if (type == PTYPE_BANKER)
            str = scrString("pdesc_06");
        else if (type == PTYPE_DANCER)
            str = scrString("pdesc_07");
        else if (type == PTYPE_DOG)
            str = scrString("pdesc_08");
        
        scrDrawTextBoxSplit(str);
        var _id = id;
        var _sfx = -1;
        
        with (o12__Game)
            _sfx = soundMenuNavi;
        
        with (oTextBox)
        {
            soundNavi = _sfx;
            yesNo = true;
            callerID = _id;
        }
        
        activate = false;
        yesNoWaiting = true;
    }
    
    if (yesNoWaiting && yesNo != -1)
    {
        if (yesNo == 0)
        {
            with (o12__Game)
                scrSfx(soundRevive, 60);
            
            scrDrawTextBoxOpenedSplit(scrString("fire_02"));
            obj = instance_create(x, y, o12_Player);
            obj.type = type;
            
            if (o12__Game.numPlayers == 0)
            {
                obj.following = activator.id;
                activator.followedBy = obj.id;
            }
            else
            {
                obj2 = o12__Game.party[o12__Game.numPlayers - 1];
                obj.following = obj2;
                obj2.followedBy = obj.id;
                var _done = false;
                
                if (!place_meeting(obj2.x - 16, obj2.y, obj_floor) && !place_meeting(obj2.x - 16, obj2.y, o12_Player))
                {
                    obj.x = obj2.x - 16;
                    obj.y = obj2.y;
                    _done = true;
                }
                
                if (!_done && !place_meeting(obj2.x + 16, obj2.y, obj_floor) && !place_meeting(obj2.x + 16, obj2.y, o12_Player))
                {
                    obj.x = obj2.x + 16;
                    obj.y = obj2.y;
                    _done = true;
                }
                
                if (!_done && !place_meeting(obj2.x, obj2.y - 16, obj_floor) && !place_meeting(obj2.x, obj2.y - 16, o12_Player))
                {
                    obj.x = obj2.x;
                    obj.y = obj2.y - 16;
                    _done = true;
                }
                
                if (!_done && !place_meeting(obj2.x, obj2.y + 16, obj_floor) && !place_meeting(obj2.x, obj2.y + 16, o12_Player))
                {
                    obj.x = obj2.x;
                    obj.y = obj2.y + 16;
                    _done = true;
                }
                
                if (!_done)
                {
                    obj.x = obj2.x;
                    obj.y = obj2.y;
                }
            }
            
            o12__Game.party[o12__Game.numPlayers] = obj.id;
            obj.partyID = o12__Game.numPlayers;
            obj.depth = 100 + o12__Game.numPlayers;
            o12__Game.numPlayers += 1;
            
            if (o12__Game.numPlayers >= 4)
            {
                o12__Game.state = -1;
                o12__Game.substate = 0;
            }
            
            if (o12__Game.numPlayers == 1)
            {
                instance_create(3344, 1552, o12_mapFire);
                instance_create(3408, 1728, o12_mapFire);
                instance_create(3552, 1568, o12_mapFire);
                instance_create(3616, 1696, o12_mapFire);
            }
            else if (o12__Game.numPlayers == 2)
            {
                instance_create(3312, 1584, o12_mapFire);
                instance_create(3424, 1712, o12_mapFire);
                instance_create(3472, 1600, o12_mapFire);
                instance_create(3616, 1616, o12_mapFire);
                instance_create(3328, 1728, o12_mapFire);
            }
            else if (o12__Game.numPlayers == 3)
            {
                instance_create(3408, 1568, o12_mapFire);
                instance_create(3280, 1664, o12_mapFire);
                instance_create(3504, 1728, o12_mapFire);
                instance_create(3568, 1552, o12_mapFire);
            }
            else if (o12__Game.numPlayers == 4)
            {
                instance_create(3296, 1680, o12_mapFire);
                instance_create(3568, 1568, o12_mapFire);
                instance_create(3584, 1696, o12_mapFire);
                instance_create(3440, 1616, o12_mapFire);
                instance_create(3344, 1712, o12_mapFire);
            }
            
            instance_destroy();
        }
        else
        {
            scrDrawTextBoxOpenedSplit(scrString("fire_03"));
        }
        
        activator.skipFrame = true;
        yesNoWaiting = false;
        yesNo = -1;
    }
}
