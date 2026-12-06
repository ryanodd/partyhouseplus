SUB_INIT = 0;
SUB_STOP = 1;
SUB_MOVE = 2;
SUB_PUSH = 3;
SUB_INTERACT = 4;
SUB_WARP = 5;
SUB_ELEVATOR = 6;
SUB_ELEVATOR_2 = 7;

if (substate == SUB_INIT)
{
    pMoveTimer = 0;
    pPushTimer = 0;
    PUSH_TIME = 40;
    NPC_MOVE_FREQ = 4;
    npcTimeTilMove = NPC_MOVE_FREQ;
    npcMoveList = array_create(0);
    scr51_SetArea();
    scr51_PlayBGM(areaID);
    scrSwitchSub(SUB_STOP);
}
else if (substate == SUB_STOP)
{
    if (holdUp)
        pDir = DIR_UP;
    else if (holdDown)
        pDir = DIR_DOWN;
    else if (holdLeft)
        pDir = DIR_LEFT;
    else if (holdRight)
        pDir = DIR_RIGHT;
    
    with (o51_Player)
    {
        x = other.pX;
        y = other.pY;
        dir = other.pDir;
    }
    
    if (holdUp || holdDown || holdLeft || holdRight)
    {
        var _npcInWay = instance_position(pX + 8 + (16 * dcos(pDir)), (pY + 8) - (16 * dsin(pDir)), o51_NPC);
        var _wallInWay = instance_position(pX + 8 + (16 * dcos(pDir)), (pY + 8) - (16 * dsin(pDir)), obj_floor);
        var _list = ds_list_create();
        var _num = collision_point_list(pX + 8 + (16 * dcos(pDir)), (pY + 8) - (16 * dsin(pDir)), o51_Thing, false, true, _list, false);
        var _thingInWay = -4;
        
        if (_num > 0)
        {
            for (var i = 0; i < _num; i++)
            {
                if (verify(ds_list_find_value(_list, i)) && ds_list_find_value(_list, i).isSolid)
                    _thingInWay = ds_list_find_value(_list, i);
            }
        }
        
        ds_list_destroy(_list);
        
        if ((verify(_wallInWay) || verify(_thingInWay)) && !verify(_npcInWay))
        {
            with (o51_Player)
                shakeCount = 1;
        }
        else
        {
            if (verify(_npcInWay))
            {
                with (o51_Player)
                    shakeCount = 1;
                
                pPushTimer++;
                
                if (pPushTimer < PUSH_TIME)
                    exit;
                else
                    npcTimeTilMove = 0;
            }
            else
            {
                pPushTimer = 0;
            }
            
            pMoveTimer = 16 / PLAYER_MOVE_SPEED;
            npcTimeTilMove--;
            
            if (npcTimeTilMove <= 0)
            {
                npcTimeTilMove = NPC_MOVE_FREQ;
                var n = 0;
                
                with (o51_NPC)
                {
                    if (wanders)
                    {
                        var _loopCount = 0;
                        var _playerInWay, _playerNextInWay;
                        
                        do
                        {
                            dir = scrChoose(0, 90, 180, 270);
                            var _myNextX = x + 8 + (16 * dcos(dir));
                            var _myNextY = (y + 8) - (16 * dsin(dir));
                            var _playerNextX = other.pX + 8 + (16 * dcos(other.pDir));
                            var _playerNextY = (other.pY + 8) - (16 * dsin(other.pDir));
                            _playerInWay = instance_position(_myNextX, _myNextY, o51_Player);
                            _wallInWay = instance_position(_myNextX, _myNextY, obj_floor);
                            _thingInWay = instance_position(_myNextX, _myNextY, o51_Thing);
                            
                            if (verify(_thingInWay))
                            {
                                if (!isSolid)
                                    _thingInWay = -4;
                            }
                            
                            if (_myNextX == _playerNextX && _myNextY == _playerNextY)
                                _playerNextInWay = true;
                            else
                                _playerNextInWay = false;
                            
                            if (_loopCount++ >= 10)
                                break;
                        }
                        until (!_playerInWay && !_wallInWay && !_playerNextInWay && !_thingInWay);
                        
                        if (!_playerInWay && !_wallInWay && !_playerNextInWay && !_thingInWay)
                            other.npcMoveList[n++] = id;
                    }
                }
            }
            
            if (pPushTimer >= PUSH_TIME)
                scrSwitchSub(SUB_PUSH);
            else
                scrSwitchSub(SUB_MOVE);
        }
    }
    
    if (fire2pressed)
    {
        var _obj;
        
        with (o51_Player)
        {
            var _list = ds_list_create();
            var _num = collision_rectangle_list((x + 8 + (16 * dcos(dir))) - 7, (y + 8) - (16 * dsin(dir)) - 7, x + 8 + (16 * dcos(dir)) + 7, ((y + 8) - (16 * dsin(dir))) + 7, o51_Thing, false, true, _list, false);
            _obj = -4;
            
            if (_num > 0)
            {
                for (var i = 0; i < _num; i++)
                {
                    var _possibleObj = ds_list_find_value(_list, i);
                    
                    if (verify(_possibleObj) && (!verify(_obj) || _possibleObj.isSolid))
                        _obj = _possibleObj;
                }
            }
            
            ds_list_destroy(_list);
            
            if (!verify(_obj))
                _obj = collision_rectangle(x + 1, y + 1, x + 14, y + 14, o51_Thing, false, true);
        }
        
        waiting = false;
        
        if (verify(_obj))
        {
            if (_obj.isNPC && _obj.looksAtPlayer)
            {
                if (_obj.x < pX)
                    _obj.dir = DIR_RIGHT;
                
                if (_obj.x > pX)
                    _obj.dir = DIR_LEFT;
                
                if (_obj.y > pY)
                    _obj.dir = DIR_UP;
                
                if (_obj.y < pY)
                    _obj.dir = DIR_DOWN;
            }
            
            scr51_Interact(_obj);
            scrSwitchSub(SUB_INTERACT);
        }
        else
        {
            scrDrawTextBoxSplit(scr51_String("default_interact"));
            scrSwitchSub(SUB_INTERACT);
        }
    }
    
    var _trigger = instance_position(pX, pY, o51_TriggerSpinzer);
    
    if (verify(_trigger))
    {
        with (o51_TriggerSpinzer)
            instance_destroy();
        
        waiting = false;
        scr51_Interact(o51_SpinzerWall);
        scrSwitchSub(SUB_INTERACT);
        exit;
    }
    
    scr51_UpdateCamera();
}
else if (substate == SUB_MOVE)
{
    pMoveTimer--;
    pX += (PLAYER_MOVE_SPEED * dcos(pDir));
    pY -= (PLAYER_MOVE_SPEED * dsin(pDir));
    
    for (var i = 0; i < array_length(npcMoveList); i++)
    {
        with (npcMoveList[i])
        {
            x += (other.PLAYER_MOVE_SPEED * dcos(dir));
            y -= (other.PLAYER_MOVE_SPEED * dsin(dir));
        }
    }
    
    if (pMoveTimer == 0)
    {
        npcMoveList = array_create(0);
        var _warp = instance_position(pX, pY, o51_Warp);
        
        if (verify(_warp))
        {
            if (_warp.forceDir != -1)
                pDir = _warp.forceDir;
            
            warpDestination = -4;
            
            if (_warp.auto)
            {
                _shortestDist = max(room_width, room_height);
                
                for (var i = 0; i < instance_number(o51_Warp); i++)
                {
                    var _dest = instance_find(o51_Warp, i);
                    
                    if (!verify(_dest))
                        continue;
                    
                    if (_dest.id == _warp.id)
                        continue;
                    
                    if (pDir == DIR_UP && _dest.y > _warp.y)
                        continue;
                    
                    if (pDir == DIR_DOWN && _dest.y < _warp.y)
                        continue;
                    
                    if (pDir == DIR_LEFT && _dest.x > _warp.x)
                        continue;
                    
                    if (pDir == DIR_RIGHT && _dest.x < _warp.x)
                        continue;
                    
                    _dist = point_distance(_warp.x, _warp.y, _dest.x, _dest.y);
                    
                    if (_dist < _shortestDist)
                    {
                        _shortestDist = _dist;
                        warpDestination = _dest.id;
                    }
                }
            }
            else
            {
                with (o51_Warp)
                {
                    if (myID == _warp.gotoID)
                        other.warpDestination = id;
                }
            }
            
            if (verify(warpDestination))
            {
                scrSwitchSub(SUB_WARP);
                scrTransition(-1, 30, 0, -200, false);
                muteBGM();
                exit;
            }
        }
        
        _warp = instance_position(pX, pY, o51_ElevatorWarp);
        
        if (verify(_warp))
        {
            if (!_warp.goesUp)
            {
                elevatorDir = 1;
                elevatorY = camera_get_view_y(view_get_camera(0)) - 16;
            }
            else
            {
                elevatorDir = -1;
                elevatorY = camera_get_view_y(view_get_camera(0)) + SCREEN_HEIGHT + 16;
            }
            
            scrSwitchSub(SUB_ELEVATOR);
            scrTransition(-1, 30, 0, -200, false);
            muteBGM();
            exit;
        }
        
        _warp = instance_position(pX, pY, o51_WarpRepeater);
        
        if (verify(_warp))
            pX += 160;
        
        scrSwitchSub(SUB_STOP);
    }
    
    scr51_UpdateCamera();
    
    with (o51_Player)
    {
        x = other.pX;
        y = other.pY;
        dir = other.pDir;
    }
}
else if (substate == SUB_PUSH)
{
    pMoveTimer--;
    
    for (var i = 0; i < array_length(npcMoveList); i++)
    {
        with (npcMoveList[i])
        {
            x += (other.PLAYER_MOVE_SPEED * dcos(dir));
            y -= (other.PLAYER_MOVE_SPEED * dsin(dir));
        }
    }
    
    if (pMoveTimer == 0)
    {
        npcMoveList = array_create(0);
        scrSwitchSub(SUB_STOP);
    }
}
else if (substate == SUB_INTERACT)
{
    if (!verify(oTextBox) && !waiting)
        scrSwitchSub(SUB_STOP);
}
else if (substate == SUB_WARP)
{
    if (scrTransitionDone())
    {
        if (verify(warpDestination))
        {
            pX = warpDestination.x + (16 * dcos(pDir));
            pY = warpDestination.y - (16 * dsin(pDir));
            scr51_SetArea();
        }
        
        scr51_PlayBGM(areaID);
        scr51_ReconcileThings();
        scrSwitchSub(SUB_STOP);
    }
}
else if (substate == SUB_ELEVATOR)
{
    if (scrTransitionDone())
    {
        if (!elevatorTrig)
        {
            scrSfxLoop(soundElevatorRun, 50);
            elevatorTrig = true;
        }
        
        elevatorY += elevatorDir;
        
        if (elevatorDir == 1 && elevatorY > (camera_get_view_y(view_get_camera(0)) + SCREEN_HEIGHT + 16))
        {
            scrSwitchSub(SUB_ELEVATOR_2);
            scrTransition(-1, 30, 0, -200, false);
            mute(soundElevatorRun);
            elevatorTrig = false;
        }
        else if (elevatorDir == -1 && elevatorY < (camera_get_view_y(view_get_camera(0)) - 16))
        {
            scrSwitchSub(SUB_ELEVATOR_2);
            scrTransition(-1, 30, 0, -200, false);
            mute(soundElevatorRun);
            elevatorTrig = false;
        }
    }
}
else if (substate == SUB_ELEVATOR_2)
{
    if (scrTransitionDone())
    {
        if (elevatorDir == -1 && areaID == AREA_HALLWAY_1)
        {
            pX = 2544;
            pY = 3200;
        }
        else if (elevatorDir == 1 && areaID == AREA_VESTIBULE)
        {
            pX = 2128;
            pY = 2944;
        }
        else if (elevatorDir == 1 && areaID == AREA_HALLWAY_1)
        {
            pX = 2032;
            pY = 3424;
        }
        else if (elevatorDir == -1 && areaID == AREA_PARKING_GARAGE)
        {
            pX = 2112;
            pY = 2944;
        }
        else if (elevatorDir == -1 && areaID == AREA_GAMES_ROOM)
        {
            pX = 2896;
            pY = 1424;
        }
        else if (elevatorDir == 1 && areaID == AREA_EXECUTIVE_LOUNGE)
        {
            pX = 4096;
            pY = 192;
        }
        
        pDir = DIR_DOWN;
        scr51_SetArea();
        scr51_PlayBGM(areaID);
        scr51_ReconcileThings();
        scrSwitchSub(SUB_STOP);
    }
}

var _yview = camera_get_view_y(view_get_camera(0));

with (o51_Thing)
    depth = ((_yview + 216) - y) + depthMod;
