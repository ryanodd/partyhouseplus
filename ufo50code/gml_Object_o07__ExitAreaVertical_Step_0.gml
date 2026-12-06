var _height = o07__Game.screenHeight;
var _transitionFinished = false;

if (room != rm07_GravGuns)
    _height = o07__Game.screenHeightEx;

if (o07__Game.state == 1 && active)
{
    if (instance_exists(o07_Player))
    {
        with (o07__EnemyShot)
            instance_destroy();
        
        with (o07_Player)
        {
            hspeed = 0;
            vspeed = 0;
            hspd = 0;
            vspd = 0;
        }
        
        with (o07_pShadow)
            instance_destroy();
        
        with (o07_pShot)
            instance_destroy();
        
        with (o07_WallBreak)
        {
            if (place_meeting(x, y, o07_Player))
                instance_destroy();
        }
        
        var halign = camera_get_view_x(view_get_camera(0)) == (floor(o07_Player.x / o07__Game.screenWidth) * o07__Game.screenWidth);
        
        if (!halign)
        {
            set_xview(approach(camera_get_view_x(view_get_camera(0)), floor(o07_Player.x / o07__Game.screenWidth) * o07__Game.screenWidth, 4));
            
            if (moveUp && o07_Player.y > y)
                o07_Player.y -= 1;
            else if (!moveUp && o07_Player.y < y)
                o07_Player.y += 1;
            
            exit;
        }
        
        if (moveUp)
        {
            with (o07_Player)
            {
                if (place_meeting(x, y, o07_zDoorVert) || y > (other.y - 16))
                {
                    y -= 2;
                    vspd = 0;
                }
            }
            
            if (camera_get_view_y(view_get_camera(0)) > ((y + 16) - _height))
            {
                set_yview(camera_get_view_y(view_get_camera(0)) - 8);
                resetPos = false;
            }
            else
            {
                with (o07_Player)
                {
                    if (!place_meeting(x, y, o07_zDoorVert))
                        _transitionFinished = true;
                }
            }
        }
        else
        {
            with (o07_Player)
            {
                if (place_meeting(x, y, o07_zDoorVert) || y < (other.y + 64))
                {
                    y += 2;
                    vspd = 0;
                }
            }
            
            if (camera_get_view_y(view_get_camera(0)) < (y + 16))
            {
                set_yview(camera_get_view_y(view_get_camera(0)) + 8);
                resetPos = false;
            }
            else
            {
                with (o07_Player)
                {
                    if (!place_meeting(x, y, o07_zDoorVert))
                        _transitionFinished = true;
                }
            }
        }
    }
}

if (_transitionFinished)
{
    o07__Game.state = UnknownEnum.Value_0;
    active = false;
    
    with (o07_Player)
    {
        if (!place_meeting(round(x / 8) * 8, y, obj_floor))
            respawnPosX = round(x / 8) * 8;
        else
            respawnPosX = x;
        
        respawnPosY = y;
        var _y = round(y / 16) * 16;
        var _mult = 1;
        
        if (flip)
            _mult = -1;
        
        repeat (64)
        {
            if (!place_meeting(respawnPosX, _y + (16 * _mult), obj_floor) && !place_meeting(respawnPosX, _y + (16 * _mult), obj_jumpthru))
            {
                _y += (16 * _mult);
            }
            else
            {
                respawnPosY = _y + _mult;
                break;
            }
        }
        
        respawnPosFlip = flip;
    }
    
    with (o07_pDrone)
    {
        x = o07_Player.x;
        y = o07_Player.y;
        isHacking = -4;
        hackingLerp = 0;
        hackingProg = 0;
    }
    
    with (o07__Game)
    {
        with (other.id)
            event_user(0);
        
        scrDeactivateOutsideArea(areaX, areaY, areaWidth, areaHeight);
        instance_activate_object(obj_jumpthrubox);
        instance_activate_object(o07__eAcid);
        instance_activate_object(o07_DoorIn);
        instance_activate_object(o07_zDoorBlock);
        instance_activate_object(o07_eSpikesRed);
        instance_activate_object(o07_EnemyWall);
        instance_activate_object(o07_SwitchWall);
        instance_activate_object(o07_SwitchWall_Permanent);
        instance_activate_object(o07_WallBlock);
        instance_activate_object(o07_WallBreak);
        instance_activate_object(o07_WallExplode);
        instance_activate_object(o07_Player);
        instance_activate_object(o07_eHeatRoom);
        instance_activate_object(o07_zDoor);
        
        with (o07__Enemy)
        {
            x = xstart;
            y = ystart;
            hp = maxHP;
            visible = false;
            alarm[9] = 1;
        }
        
        with (o07__EnemyMoveable)
        {
            x = xstart;
            y = ystart;
            hp = maxHP;
            visible = false;
            alarm[9] = 1;
        }
        
        with (o07_SwitchWall)
        {
            active = true;
            event_perform(ev_step, ev_step_normal);
        }
        
        with (o07_SwitchWall_Permanent)
            active = true;
        
        with (o07_ShootButton)
        {
            event_perform(ev_alarm, 1);
            alarm[1] = 1;
        }
        
        with (o07_ShootButton_Permanent)
        {
            event_perform(ev_alarm, 1);
            alarm[1] = 1;
        }
        
        with (o07_WallExplode)
        {
            exploding = -1;
            image_index = 0;
            
            if (!place_meeting(x, y, o07_Player))
            {
                visible = true;
                doExplosionEffect = true;
            }
        }
        
        with (o07_Terminal)
            visible = true;
        
        checkDoors = true;
        
        with (o07_EnemyRespawner)
        {
            if (!instance_exists(owner))
                respawnCount--;
            
            if (respawnCount <= 0)
                event_user(0);
        }
        
        other.resetPos = true;
    }
    
    if (verify(o07__Game) && o07__Game.state == UnknownEnum.Value_0 && global.BGM == -4)
    {
    }
}

if (resetPos && (instance_number(o07__EnemyMoveable) > 0 || instance_number(o07__Enemy) > 0))
{
    event_user(0);
    resetPos = false;
}

enum UnknownEnum
{
    Value_0
}
