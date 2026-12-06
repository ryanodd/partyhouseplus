if (!variable_instance_exists(id, "resetPos"))
    resetPos = false;

var _height = (room == rm07_GravGuns) ? o07__Game.screenHeight : o07__Game.screenHeightEx;
var _transitionFinished = false;

if (o07__Game.state == UnknownEnum.Value_1 && active)
{
    o07__Game.bossHP = 0;
    o07__Game.bossHPDraw = 0;
    
    if (instance_exists(o07_Player))
    {
        with (o07__EnemyShot)
            instance_destroy();
        
        with (o07_Player)
        {
            hspeed = 0;
            vspeed = 0;
        }
        
        var _areaYBuffer = 0;
        var _yTarget = ceil((floor(o07_Player.y / _height) * _height) + _areaYBuffer);
        var valign = camera_get_view_y(view_get_camera(0)) == _yTarget;
        
        if (!valign)
        {
            set_yview(approach(camera_get_view_y(view_get_camera(0)), _yTarget, 4));
            
            if (moveLeft && o07_Player.x > x)
                o07_Player.x -= 2;
            else if (!moveLeft && o07_Player.x < x)
                o07_Player.x += 2;
            
            exit;
        }
        
        if (moveLeft)
        {
            if (o07_Player.x > (x - 32))
                o07_Player.x -= 2;
            
            if (camera_get_view_x(view_get_camera(0)) > ((x + 16) - o07__Game.screenWidth))
            {
                set_xview(camera_get_view_x(view_get_camera(0)) - 8);
                resetPos = false;
            }
            else
            {
                _transitionFinished = true;
            }
        }
        else
        {
            if (o07_Player.x < (x + 64))
                o07_Player.x += 2;
            
            if (camera_get_view_x(view_get_camera(0)) < (x + 16))
            {
                set_xview(camera_get_view_x(view_get_camera(0)) + 8);
                resetPos = false;
            }
            else
            {
                _transitionFinished = true;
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
        respawnPosX = round(x / 8) * 8;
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
        
        if (!place_meeting(x, y + 1, o07_DoorPadBot) && !place_meeting(x, y - 1, o07_DoorPadTop))
        {
            with (o07_zDoor)
            {
                if (state == 2)
                {
                    state = 3;
                    sprite_index = s07_DoorClose;
                    image_index = 0;
                }
            }
        }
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
        
        with (o07_eTurret)
        {
            if (o07_Player.x < x)
            {
                image_index = 0;
                faceLeft = true;
            }
            else
            {
                image_index = 2;
                faceLeft = false;
            }
        }
        
        with (o07_eTurretHide)
        {
            if (o07_Player.x < x)
            {
                image_index = 0;
                faceLeft = true;
            }
            else
            {
                image_index = 2;
                faceLeft = false;
            }
        }
        
        with (o07_eTurretTop)
        {
            if (o07_Player.x < x)
            {
                image_index = 0;
                faceLeft = true;
            }
            else
            {
                image_index = 2;
                faceLeft = false;
            }
        }
        
        with (o07_eHopper)
            faceLeft = o07_Player.x < x;
        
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
    Value_0,
    Value_1
}
