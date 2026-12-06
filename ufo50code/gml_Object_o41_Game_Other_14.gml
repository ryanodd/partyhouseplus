if (subState == 0)
{
    subState = 1;
    
    with (o41_Mini)
    {
        disableMovement = true;
        deltaX = 0;
        deltaY = 0;
        hurtTimer = o41_Game.TRANS_SHRINK_IN_LENGTH + 1;
        superSmall = false;
    }
    
    scr41_Freeze();
    
    if (microAdvanceDirection == 0)
    {
        muteBGM();
        scrSfx(soundSizeChange, 85);
        scrTransition(TRANS_SHRINK_IN_TYPE, TRANS_SHRINK_IN_LENGTH, 0, -50, false);
    }
}

if (subState == 1)
{
    if (scrTransitionDone())
    {
        if (global.mmLevel == LEVEL_REGULAR)
        {
            var objUnder = collision_rectangle(o41_Mini.bbox_left, o41_Mini.bbox_bottom + 1, o41_Mini.bbox_right, o41_Mini.bbox_bottom + 2, o41__PickupCreature, false, true);
            
            if (!verify(objUnder))
                objUnder = collision_rectangle(o41_Mini.bbox_left, o41_Mini.bbox_bottom + 1, o41_Mini.bbox_right, o41_Mini.bbox_bottom + 2, o41__Pickup, false, true);
            
            if (verify(objUnder))
            {
                scr41_ObjectCopy(objUnder, global.mmObjUnder);
                global.mmObjUnder.xPos = objUnder.x - o41_Mini.x;
                global.mmObjUnder.yPos = objUnder.y - o41_Mini.y;
                global.mmObjUnder.absoluteX = objUnder.x;
                global.mmObjUnder.absoluteY = objUnder.y;
                global.mmObjUnder.faceDirection = objUnder.faceDirection;
            }
            else
            {
                scr41_ObjectClear(global.mmObjUnder);
            }
            
            if (verify(o41_Max))
            {
                maxX = o41_Max.x;
                maxY = o41_Max.y;
                maxDir = o41_Max.faceDirection;
                maxRoom = room;
            }
            else
            {
                maxRoom = maxHomeRoom;
                maxDir = maxHomeDir;
                maxX = maxHomeX;
                maxY = maxHomeY;
            }
            
            futureState = STATE_PLAY;
            prevRoom = room;
            global.mmPrevLevel = global.mmLevel;
            room_goto(rm41_Small);
            exit;
        }
        else if (global.mmLevel == LEVEL_SMALL)
        {
            if ((!o41_Mini.onGround && o41_Mini.gravityOn) || !collision_point(o41_Mini.x - 2, bboxBottom(o41_Mini) + 1, oJPlat____Floor, 0, 1) || !collision_point(o41_Mini.x + 2, bboxBottom(o41_Mini) + 1, oJPlat____Floor, 0, 1))
            {
                o41_Mini.disableMovement = false;
                scr41_Unfreeze();
                futureState = STATE_PLAY;
                exit;
            }
            
            eventTracker[EVENT_VISITED_MICRO] = true;
            smallX = (floor(o41_Mini.x / 16) * 16) + 8;
            smallY = o41_Mini.y;
            var objUnder = collision_rectangle(o41_Mini.bbox_left, o41_Mini.bbox_bottom + 1, o41_Mini.bbox_right, o41_Mini.bbox_bottom + 2, o41__PickupCreature, false, true);
            
            if (!verify(objUnder))
                objUnder = collision_rectangle(o41_Mini.bbox_left, o41_Mini.bbox_bottom + 1, o41_Mini.bbox_right, o41_Mini.bbox_bottom + 2, o41__Pickup, false, true);
            
            if (!verify(objUnder))
                objUnder = collision_rectangle(o41_Mini.bbox_left, o41_Mini.bbox_bottom + 1, o41_Mini.bbox_right, o41_Mini.bbox_bottom + 2, o41__NPC, false, true);
            
            if (!verify(objUnder))
                objUnder = collision_rectangle(o41_Mini.bbox_left, o41_Mini.bbox_bottom + 1, o41_Mini.bbox_right, o41_Mini.bbox_bottom + 2, o41__MovingPlatform, false, true);
            
            if (verify(objUnder))
            {
                scr41_ObjectCopy(objUnder, global.mmObjUnder);
                global.mmObjUnder.xPos = objUnder.x - o41_Mini.x;
                global.mmObjUnder.yPos = objUnder.y - o41_Mini.y;
                global.mmObjUnder.absoluteX = objUnder.x;
                global.mmObjUnder.absoluteY = objUnder.y;
                global.mmObjUnder.faceDirection = objUnder.faceDirection;
                microObjUnderID = objUnder.id;
                
                if (global.mmObjUnder.category == CAT_PICKUP)
                    objUnder.x = smallX - 8;
            }
            else
            {
                scr41_ObjectClear(global.mmObjUnder);
                microObjUnderID = -4;
            }
            
            if (verify(o41_Max))
            {
                maxX = o41_Max.x;
                maxY = o41_Max.y;
                maxDir = o41_Max.faceDirection;
                maxRoom = room;
            }
            else
            {
                maxRoom = maxHomeRoom;
                maxDir = maxHomeDir;
                maxX = maxHomeX;
                maxY = maxHomeY;
            }
            
            if (verify(objUnder))
            {
                if (objUnder.type == o41_GearFaceBoss || objUnder.type == o41_GearFace)
                    shrinkZone = SHRINK_ROOM;
                else
                    shrinkZone = objUnder.category;
            }
            else if (position_meeting(smallX, smallY, o41_ShrinkZoneAscii))
            {
                shrinkZone = SHRINK_LOCATION;
            }
            else if (position_meeting(smallX, smallY, o41_ShrinkZoneRoom))
            {
                shrinkZone = SHRINK_ROOM;
            }
            else if (position_meeting(smallX, smallY, o41_ShrinkZoneRoomAuto))
            {
                shrinkZone = SHRINK_ROOM_AUTO;
            }
            else if (position_meeting(smallX, smallY, o41_ShrinkZoneNoReward))
            {
                shrinkZone = SHRINK_NO_REWARD;
            }
            else if (position_meeting(smallX, smallY, o41_ShrinkZoneNoCave))
            {
                shrinkZone = SHRINK_NO_CAVE;
            }
            else if (position_meeting(smallX, smallY, o41_ShrinkZoneControlReward))
            {
                shrinkZone = SHRINK_CONTROL_REWARD;
                var shrinkHere = collision_point(smallX, smallY, o41_ShrinkZoneControlReward, 0, 1);
                
                with (shrinkHere)
                    other.shrinkReward = shrinkReward;
            }
            else
            {
                shrinkZone = SHRINK_RANDOM;
            }
            
            if (microAdvanceDirection != 0 && microInterior)
                shrinkZone = SHRINK_RANDOM;
            
            if (shrinkZone == SHRINK_LOCATION || shrinkZone == SHRINK_ROOM || shrinkZone == SHRINK_ROOM_AUTO)
            {
                var arraySize;
                
                if (!is_array(microVisited))
                    arraySize = 0;
                else
                    arraySize = array_length(microVisited);
                
                if (!scr41_HasVisited(smallX, smallY))
                {
                    microVisited[arraySize][0] = smallX;
                    microVisited[arraySize][1] = smallY;
                }
            }
            
            if (shrinkZone == SHRINK_CREATURE || shrinkZone == SHRINK_MOVING_PLATFORM || shrinkZone == SHRINK_NPC)
            {
                microMapLeft = MICROMAP_END;
                microMapRight = MICROMAP_END;
            }
            else
            {
                instance_deactivate_object(o41__PickupCreature);
                instance_deactivate_object(o41__ShrinkMarker);
                
                if (position_meeting(smallX - 16, bboxBottom(o41_Mini), oJPlat___Wall))
                    microMapLeft = MICROMAP_WALL;
                else if (!position_meeting(smallX - 16, bboxBottom(o41_Mini) + 1, oJPlat____Floor))
                    microMapLeft = MICROMAP_PIT;
                else
                    microMapLeft = MICROMAP_OPEN;
                
                if (position_meeting(smallX + 16, bboxBottom(o41_Mini), oJPlat___Wall))
                    microMapRight = MICROMAP_WALL;
                else if (!position_meeting(smallX + 16, bboxBottom(o41_Mini) + 1, oJPlat____Floor))
                    microMapRight = MICROMAP_PIT;
                else
                    microMapRight = MICROMAP_OPEN;
                
                if (collision_rectangle(smallX - 1, o41_Mini.y - 19, smallX + 1, o41_Mini.y - 4, oJPlat___Wall, false, 0))
                    microMapCeiling = true;
                else
                    microMapCeiling = false;
            }
            
            if (microAdvanceDirection != 0 && microInterior)
                shrinkZone = SHRINK_RANDOM;
            
            with (o41_Mini)
                visible = false;
            
            with (objUnder)
                faceDirection = RIGHT;
            
            with (oTransition)
                instance_destroy();
            
            var _defaultZoneBGM = scr41_GetZoneBGM();
            shrinkBGM = _defaultZoneBGM;
            var _zone = instance_position(smallX, smallY, o41__ShrinkZone);
            
            if (verify(_zone) && _zone.bgm != -1)
                shrinkBGM = _zone.bgm;
            
            shrinkLeftBGM = _defaultZoneBGM;
            
            if (position_meeting(smallX - 16, smallY, o41_ShrinkZoneAscii) || position_meeting(smallX - 16, smallY, o41_ShrinkZoneRoom) || position_meeting(smallX - 16, smallY, o41_ShrinkZoneRoomAuto))
            {
                _zone = instance_position(smallX - 16, smallY, o41__ShrinkZone);
                
                if (verify(_zone) && _zone.bgm != -1 && !microInterior)
                    shrinkLeftBGM = _zone.bgm;
            }
            
            shrinkRightBGM = _defaultZoneBGM;
            
            if (position_meeting(smallX + 16, smallY, o41_ShrinkZoneAscii) || position_meeting(smallX + 16, smallY, o41_ShrinkZoneRoom) || position_meeting(smallX + 16, smallY, o41_ShrinkZoneRoomAuto))
            {
                _zone = instance_position(smallX + 16, smallY, o41__ShrinkZone);
                
                if (verify(_zone) && _zone.bgm != -1 && !microInterior)
                    shrinkRightBGM = _zone.bgm;
            }
            
            subState = 2;
        }
    }
}

if (subState == 2)
{
    if (stateTimer == 1)
    {
        futureState = STATE_PLAY;
        prevRoom = room;
        global.mmPrevLevel = global.mmLevel;
        var destRoom;
        
        if (shrinkZone == SHRINK_ROOM || shrinkZone == SHRINK_ROOM_AUTO)
            destRoom = scr41_GotoMicroRoom(smallX, smallY);
        else
            destRoom = rm41_Micro;
        
        room_goto(destRoom);
        exit;
    }
    
    stateTimer++;
}
