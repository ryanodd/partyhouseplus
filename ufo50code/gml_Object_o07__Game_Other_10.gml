if (keyboard_check_pressed(vk_tab))
    debugOn = !debugOn;

if (!debugOn)
    exit;

switch (state)
{
    case UnknownEnum.Value_0:
        var _changeRoom = false;
        
        if (keyboard_check_pressed(ord("1")) && room != rm07_GravGuns)
        {
            if (room == rm07_GravGuns2)
            {
                if (!keyboard_check(vk_shift))
                    currArea = 8;
                else
                    currArea = 24;
            }
            else if (room == rm07_GravGuns3)
            {
                currArea = 21;
            }
            else if (room == rm07_GravGuns4)
            {
                currArea = 30;
            }
            
            room_goto(rm07_GravGuns);
            _changeRoom = true;
        }
        
        if (keyboard_check_pressed(ord("2")) && room != rm07_GravGuns2)
        {
            if (!keyboard_check(vk_shift))
                currArea = 65;
            else
                currArea = 34;
            
            room_goto(rm07_GravGuns2);
            _changeRoom = true;
        }
        
        if (keyboard_check_pressed(ord("3")) && room != rm07_GravGuns3)
        {
            currArea = 78;
            room_goto(rm07_GravGuns3);
            _changeRoom = true;
        }
        
        if (keyboard_check_pressed(ord("4")) && room != rm07_GravGuns4)
        {
            currArea = 113;
            room_goto(rm07_GravGuns4);
            _changeRoom = true;
        }
        
        if (!keyboard_check(vk_shift))
        {
            if (keyboard_check_pressed(ord("5")))
            {
                var _hasMods = true;
                
                for (var i = 0; i < 4; i++)
                {
                    if (modSlot[i] == 0)
                    {
                        _hasMods = false;
                        break;
                    }
                }
                
                for (var i = 0; i < 4; i++)
                {
                    if (!_hasMods)
                        modSlot[i] = 99;
                    else
                        modSlot[i] = 0;
                }
            }
            
            if (keyboard_check_pressed(ord("6")))
            {
                var _hasCodes = false;
                
                for (var i = 0; i < 4; i++)
                {
                    if (codes[i] == 1)
                    {
                        _hasCodes = true;
                        break;
                    }
                }
                
                for (var i = 0; i < 4; i++)
                    codes[i] = !_hasCodes;
            }
        }
        else
        {
            var _warpto;
            _warpto[0] = x;
            _warpto[1] = y;
            
            if (keyboard_check_pressed(ord("5")))
            {
                if (room == rm07_GravGuns)
                {
                    var _tempdoor = instance_create(1680, 1824, o07_DoorIn);
                    debugWarpTo = 17;
                    _warpto = scr07_PlayerTraverseDoor();
                    instance_destroy(_tempdoor);
                }
                else if (room == rm07_GravGuns2)
                {
                    var _tempdoor = instance_create(1840, 96, o07_DoorIn);
                    debugWarpTo = 44;
                    _warpto = scr07_PlayerTraverseDoor();
                    instance_destroy(_tempdoor);
                }
                else if (room == rm07_GravGuns3)
                {
                    var _tempdoor = instance_create(1184, 992, o07_DoorIn);
                    debugWarpTo = 84;
                    _warpto = scr07_PlayerTraverseDoor();
                    instance_destroy(_tempdoor);
                }
                else if (room == rm07_GravGuns4)
                {
                    debugWarpTo = 4000;
                    _warpto = scr07_PlayerTraverseDoor();
                }
            }
            else if (keyboard_check_pressed(ord("6")))
            {
                if (room == rm07_GravGuns2)
                {
                    var _tempdoor = instance_create(3136, 1936, o07_DoorIn);
                    debugWarpTo = 64;
                    _warpto = scr07_PlayerTraverseDoor();
                    instance_destroy(_tempdoor);
                }
            }
            
            if (_warpto[0] != x || _warpto[1] != y)
            {
                o07_Player.x = _warpto[0];
                o07_Player.y = _warpto[1];
                o07_Player.flip = false;
                o07_Player.respawnPosX = _warpto[0];
                o07_Player.respawnPosY = _warpto[1];
                o07_Player.respawnPosFlip = o07_Player.flip;
            }
        }
        
        if (keyboard_check_pressed(ord("7")))
        {
            bossActive = false;
            
            with (o07_EnemyWall)
                event_perform(ev_alarm, 0);
            
            with (o07_SwitchWall)
                event_perform(ev_alarm, 0);
        }
        
        if (keyboard_check_pressed(ord("8")))
            debugDisp = !debugDisp;
        
        if (keyboard_check_pressed(ord("9")))
        {
            if (!keyboard_check(vk_shift))
            {
                with (o07_eBossX_Phase1)
                    hp = 1;
                
                with (o07_eBossX_Phase2)
                    hp = 1;
                
                with (o07_eBossX_Phase3)
                    hp = 1;
                
                with (o07_eBossX_Phase3_Ball)
                    hp = 1;
                
                with (o07_eBossX_Phase3_Head)
                    hp = 1;
            }
            else
            {
                o07__Game.hp = 1;
            }
        }
        
        if (_changeRoom)
        {
            newRoom = true;
            tileFlicker = 50;
            alarm[0] = 5;
            alarm[2] = 1;
        }
        
        if (keyboard_check_pressed(ord("M")))
        {
            __step = 0;
            __pos = [0, 0];
            __view_moved = false;
            state = UnknownEnum.Value_4;
        }
        
        break;
    
    case UnknownEnum.Value_2:
        if (keyboard_check_pressed(vk_pageup) || keyboard_check_pressed(vk_add))
            modLimit++;
        
        if (keyboard_check_pressed(vk_pagedown) || keyboard_check_pressed(vk_subtract))
            modLimit--;
        
        if (keyboard_check_pressed(vk_delete))
            modSlot[sel] = 0;
        
        if (keyboard_check_pressed(vk_home) && sel > 0)
            modSlot[sel - 1] = 99;
        
        if (keyboard_check_pressed(vk_end) && sel < 3)
            modSlot[sel + 1] = 99;
        
        break;
    
    case UnknownEnum.Value_4:
        if (keyboard_check_pressed(ord("M")))
        {
            scr07_DoMap(true);
            state = UnknownEnum.Value_0;
        }
        
        break;
}

enum UnknownEnum
{
    Value_0,
    Value_2 = 2,
    Value_4 = 4
}
