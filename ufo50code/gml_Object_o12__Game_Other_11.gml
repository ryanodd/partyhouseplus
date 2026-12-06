scrGetInput(0);

if (area == 0)
    obj = angel;
else
    obj = party[0];

with (obj)
{
    if (!visible)
        exit;
    
    holdUp = other.holdUp;
    holdDown = other.holdDown;
    holdLeft = other.holdLeft;
    holdRight = other.holdRight;
    var _noFly = -4;
    var _thing = -4;
    var _npc = -4;
    var _wall = -4;
    
    if (moveTimer == 0)
    {
        if (holdUp)
        {
            dir = 0;
            _noFly = instance_position(x, y - 16, o12_mapNoFly);
            _thing = instance_position(x, y - 16, o12__Thing);
            _npc = instance_position(x, y - 16, o12_mapNPC);
            _wall = instance_position(x, y - 16, obj_floor);
            
            if (position_meeting(x + 8, y + 8, o12_mapHeightChange))
                other.partyHeight = 1;
            else if (position_meeting(x + 8, y + 8, o12_mapHeightChangeRev))
                other.partyHeight = 0;
        }
        else if (holdDown)
        {
            dir = 1;
            _noFly = instance_position(x, y + 16, o12_mapNoFly);
            _thing = instance_position(x, y + 16, o12__Thing);
            _npc = instance_position(x, y + 16, o12_mapNPC);
            _wall = instance_position(x, y + 16, obj_floor);
            
            if (position_meeting(x + 8, y + 8, o12_mapHeightChange))
                other.partyHeight = 0;
            else if (position_meeting(x + 8, y + 8, o12_mapHeightChangeRev))
                other.partyHeight = 1;
        }
        else if (holdLeft)
        {
            dir = 2;
            _noFly = instance_position(x - 16, y, o12_mapNoFly);
            _thing = instance_position(x - 16, y, o12__Thing);
            _npc = instance_position(x - 16, y, o12_mapNPC);
            _wall = instance_position(x - 16, y, obj_floor);
        }
        else if (holdRight)
        {
            dir = 3;
            _noFly = instance_position(x + 16, y, o12_mapNoFly);
            _thing = instance_position(x + 16, y, o12__Thing);
            _npc = instance_position(x + 16, y, o12_mapNPC);
            _wall = instance_position(x + 16, y, obj_floor);
        }
    }
    
    moved = false;
    moveAmount = 1;
    
    if (scr12_RidingHorses(true))
    {
        moveAmount = 2;
        
        if (moveTimer == 0 && (holdLeft || holdRight || holdUp || holdDown))
        {
            if (!instance_exists(_noFly))
            {
                moved = true;
                
                if (holdUp)
                {
                    deltaX = 0;
                    deltaY = -2;
                }
                else if (holdDown)
                {
                    deltaX = 0;
                    deltaY = 2;
                }
                else if (holdLeft)
                {
                    deltaX = -2;
                    deltaY = 0;
                }
                else if (holdRight)
                {
                    deltaX = 2;
                    deltaY = 0;
                }
            }
        }
    }
    else if (o12__Game.rideHorse == o12__Game.HORSE_RENTED_RIDING)
    {
        moveAmount = 2;
        
        if (moveTimer == 0 && (holdLeft || holdRight || holdUp || holdDown))
        {
            if (!instance_exists(_wall))
            {
                moved = true;
                
                if (holdUp)
                {
                    deltaX = 0;
                    
                    if (scr12_TileCheck(x + 8, y + 8) == "SWAMP")
                    {
                        deltaY = -1;
                        moveAmount = 1;
                    }
                    else
                    {
                        deltaY = -2;
                    }
                }
                else if (holdDown)
                {
                    deltaX = 0;
                    
                    if (scr12_TileCheck(x + 8, y + 8) == "SWAMP")
                    {
                        deltaY = 1;
                        moveAmount = 1;
                    }
                    else
                    {
                        deltaY = 2;
                    }
                }
                else if (holdLeft)
                {
                    if (scr12_TileCheck(x + 8, y + 8) == "SWAMP")
                    {
                        deltaX = -1;
                        moveAmount = 1;
                    }
                    else
                    {
                        deltaX = -2;
                    }
                    
                    deltaY = 0;
                }
                else if (holdRight)
                {
                    if (scr12_TileCheck(x + 8, y + 8) == "SWAMP")
                    {
                        deltaX = 1;
                        moveAmount = 1;
                    }
                    else
                    {
                        deltaX = 2;
                    }
                    
                    deltaY = 0;
                }
            }
        }
    }
    else if (moveTimer == 0 && (holdLeft || holdRight || holdUp || holdDown))
    {
        if (instance_exists(_npc))
        {
            if (pushTimer < 60)
            {
                pushTimer++;
            }
            else
            {
                pushTimer = 30;
                
                with (_npc)
                {
                    if (moveTimer == 0)
                    {
                        forceMove = true;
                        event_user(0);
                    }
                }
            }
        }
        else if (!instance_exists(_wall))
        {
            moved = true;
            
            if (holdUp)
            {
                dir = 0;
                deltaX = 0;
                deltaY = -1;
            }
            else if (holdDown)
            {
                dir = 1;
                deltaX = 0;
                deltaY = 1;
            }
            else if (holdLeft)
            {
                dir = 2;
                deltaX = -1;
                deltaY = 0;
            }
            else if (holdRight)
            {
                dir = 3;
                deltaX = 1;
                deltaY = 0;
            }
        }
    }
    
    if (moved)
    {
        if (scr12_RidingHorses(true))
        {
            if (holdUp && (y - 16) < 0)
                moved = false;
            else if (holdDown && (y + 16) > (room_height - 16))
                moved = false;
            else if (holdLeft && (x - 16) < 0)
                moved = false;
            else if (holdRight && (x + 16) > (room_width - 16))
                moved = false;
        }
        
        if (height == 0)
        {
            if (holdUp && position_meeting(x, y - 16, o12_mapHigh))
                moved = false;
            else if (holdDown && position_meeting(x, y + 16, o12_mapHigh))
                moved = false;
            else if (holdLeft && position_meeting(x - 16, y, o12_mapHigh))
                moved = false;
            else if (holdRight && position_meeting(x + 16, y, o12_mapHigh))
                moved = false;
        }
        else if (holdUp && position_meeting(x, y - 16, o12_mapLow))
        {
            moved = false;
        }
        else if (holdDown && position_meeting(x, y + 16, o12_mapLow))
        {
            moved = false;
        }
        else if (holdLeft && position_meeting(x - 16, y, o12_mapLow))
        {
            moved = false;
        }
        else if (holdRight && position_meeting(x + 16, y, o12_mapLow))
        {
            moved = false;
        }
        
        if (!moved)
        {
            deltaX = 0;
            deltaY = 0;
        }
    }
    
    if (other.fire1pressedBuffered && moveTimer == 0)
    {
        moved = false;
        deltaX = 0;
        deltaY = 0;
    }
    
    if (moved)
    {
        bonkReady = true;
        var _doorSaloon = -4;
        
        if (holdUp)
            _doorSaloon = instance_position(x, y - 16, o12_DoorSaloon);
        
        if (instance_exists(_doorSaloon))
        {
            with (o12__Game)
            {
                scrSfx(soundDoorSaloon, 60, false, false);
                sfxTransitionSuppress = true;
            }
            
            with (_doorSaloon)
                open = true;
        }
        
        moveTimer = 16 / moveAmount;
        
        if (partyID == -1)
            n = 0;
        else
            n = 1;
        
        for (i = n; i < 4; i++)
        {
            with (o12__Game.party[i])
            {
                moveTimer = following.moveTimer;
                moveAmount = following.moveAmount;
                deltaX = 0;
                deltaY = 0;
                
                if (following.x < x)
                {
                    deltaX = -moveAmount;
                    dir = 2;
                }
                else if (following.x > x)
                {
                    deltaX = moveAmount;
                    dir = 3;
                }
                else if (following.y < y)
                {
                    deltaY = -moveAmount;
                    dir = 0;
                }
                else if (following.y > y)
                {
                    deltaY = moveAmount;
                    dir = 1;
                }
            }
        }
        
        if (!rideHorseToggle || moveTimer == 16)
        {
            with (o12_mapEnemy)
                event_user(0);
        }
        
        with (o12_mapNPC)
            event_user(0);
        
        with (o12_mapAnimal)
            event_user(0);
    }
    
    if (!moved && moveTimer == 0 && bonkReady && !instance_exists(_thing) && (holdLeft || holdRight || holdUp || holdDown))
    {
        with (o12__Game)
            scrSfx(soundWallBonk, 10, false, false);
        
        bonkReady = false;
    }
    
    if (moveTimer == 0)
    {
        if (other.fire2pressed)
        {
            other.fire1pressedBuffered = false;
            
            if (canCheck)
            {
                var _x = x;
                var _y = y;
                
                if (dir == 3)
                    _x += 16;
                else if (dir == 0)
                    _y -= 16;
                else if (dir == 2)
                    _x -= 16;
                else
                    _y += 16;
                
                var checkObj = instance_position(_x, _y, o12__Thing);
                
                if (instance_exists(checkObj))
                {
                    checkObj.activate = true;
                    checkObj.activator = id;
                }
                else if (other.area == 1000)
                {
                    checkObj = instance_position(_x, _y, o12_mapForage);
                    
                    if (instance_exists(checkObj))
                        scrDrawTextBoxSplit(scrString("map_forage"));
                    else
                        scrDrawTextBoxSplit(scrString("chest_open_nothing"));
                }
                else
                {
                    checkObj = instance_position(_x, _y, o12_mapMine);
                    
                    if (instance_exists(checkObj))
                        scrDrawTextBoxSplit(scrString("map_mine"));
                    else
                        scrDrawTextBoxSplit(scrString("chest_open_nothing"));
                }
                
                canCheck = false;
            }
            else
            {
                canCheck = true;
            }
        }
        else if ((other.fire1pressed || other.fire1pressedBuffered) && other.area > 0)
        {
            if (canCheck)
            {
                with (other)
                {
                    scrSfx(soundMenuMainEnter, 50);
                    state = 2;
                    substate = 0;
                    sel = 0;
                    skipFrame = true;
                }
                
                canCheck = false;
            }
            else
            {
                canCheck = true;
            }
            
            other.fire1pressedBuffered = false;
        }
    }
    else if (other.fire1pressed && other.area > 0)
    {
        other.fire1pressedBuffered = true;
    }
}
