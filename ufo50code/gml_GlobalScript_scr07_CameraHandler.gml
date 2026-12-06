function scr07_CameraHandler()
{
    if (!verify(o07_Player))
        exit;
    
    if (state != 0)
    {
        scrollOffset = 0;
        scrollSpeed = 0;
        exit;
    }
    
    if (instance_exists(oDCut))
        exit;
    
    if (o07_Player.dead)
        exit;
    
    if (scr07_BossXRoom().growing && scr07_BossXRoom().width < 512)
        exit;
    
    var _viewYPrev = camera_get_view_y(view_get_camera(0));
    var _areaYBuffer = 0;
    
    if (cutsceneActive)
    {
        with (o07__Enemy)
        {
            x = xprevious;
            y = yprevious;
            image_index -= image_speed;
            
            for (var i = 0; i < 12; i++)
            {
                if (alarm[i] > 0)
                    alarm[i]++;
            }
        }
        
        with (o07__EnemyMoveable)
        {
            x = xprevious;
            y = yprevious;
            image_index -= image_speed;
            
            for (var i = 0; i < 12; i++)
            {
                if (alarm[i] > 0)
                    alarm[i]++;
            }
        }
        
        with (o07_Player)
        {
            if (dead)
            {
                set_view(clamp(floor(camera_get_view_x(view_get_camera(0))), areaX, (areaX + areaWidth) - screenWidth), clamp(floor(camera_get_view_y(view_get_camera(0))), areaY + _areaYBuffer, (areaY + areaHeight) - screenHeight));
                cutsceneActive = 0;
                exit;
            }
        }
        
        if (cutsceneLerp == -1 && cutsceneActive == 1)
        {
            cutsceneFromX = camera_get_view_x(view_get_camera(0));
            cutsceneFromY = camera_get_view_y(view_get_camera(0));
        }
        
        if (cutsceneActive == 1)
        {
            cutsceneLerp = approach(cutsceneLerp, 4, 0.05);
            
            if (cutsceneLerp == 4)
                cutsceneActive = 2;
        }
        
        if (cutsceneActive == 2 && !instance_exists(oTextBox))
        {
            cutsceneLerp = approach(cutsceneLerp, -1, 0.05);
            
            if (cutsceneLerp == -1 && camera_get_view_x(view_get_camera(0)) == cutsceneFromX && camera_get_view_y(view_get_camera(0)) == cutsceneFromY)
                cutsceneActive = 0;
        }
        
        set_view(approach(camera_get_view_x(view_get_camera(0)), lerp(cutsceneFromX, cutsceneFocusX - 192, clamp(cutsceneLerp, 0, 1)), 16), approach(camera_get_view_y(view_get_camera(0)), lerp(cutsceneFromY, cutsceneFocusY - 108, clamp(cutsceneLerp, 0, 1)), 16));
    }
    else if (!o07_Player.on_ground)
    {
        if (o07_Player.fire2pressed)
        {
            o07_Player.yLand = o07_Player.y;
            scrollSpeed = 0;
        }
        
        var _floorColl = collision_rectangle(o07_Player.x - 8, o07_Player.y, o07_Player.x + 8, o07_Player.y + (o07_Player.yscale * 64), obj_floor, true, false) != -4 || collision_rectangle(o07_Player.x - 8, o07_Player.y, o07_Player.x + 8, o07_Player.y + (o07_Player.yscale * 64), obj_jumpthru, true, false) != -4;
        var _airDist = abs(o07_Player.y - o07_Player.yLand);
        var _senseDangerBelow = false;
        
        if (!_floorColl)
        {
            with (o07_Player)
            {
                var _y = round(y / 4) * 4;
                var _l = 0;
                
                repeat (32)
                {
                    if (place_meeting(x, _y, o07__eSpikes) || place_meeting(x, _y, o07__eAcid))
                    {
                        if (abs(_y - y) > 120 || _y < (camera_get_view_y(view_get_camera(0)) + 16) || _y > ((camera_get_view_y(view_get_camera(0)) + o07__Game.screenHeight) - 16))
                            _senseDangerBelow = true;
                        
                        break;
                    }
                    else if (place_meeting(x, _y, obj_floor) || place_meeting(x, _y, obj_jumpthru) || place_meeting(x, _y, o07_ThreatIgnore))
                    {
                        break;
                    }
                    
                    if (!flip && vspd > 0)
                        _y += round(min(12, abs(vspd) * 2));
                    else if (flip && vspd < 0)
                        _y -= round(min(12, abs(vspd) * 2));
                    else
                        break;
                    
                    _l++;
                }
            }
        }
        
        if (o07_Player.holdUp || o07_Player.holdDown || _senseDangerBelow || abs(o07_Player.vspd) >= 10)
        {
            _floorColl = false;
            
            if (_airDist > 8 || _senseDangerBelow)
            {
                scrollOffset = o07_Player.holdDown - o07_Player.holdUp;
                
                if (_senseDangerBelow && scrollOffset == 0)
                {
                    scrollOffset = sign(o07_Player.vspd);
                    scrollSpeed = 6;
                }
                else if (abs(o07_Player.vspd) >= 10)
                {
                    scrollOffset = sign(o07_Player.vspd);
                    scrollSpeed = 16;
                }
                else
                {
                    o07_Player.lookCount = scrollOffset * o07_Player.lookCountThresh;
                }
                
                if (_airDist > 16)
                {
                    o07_Player.yLand = o07_Player.y - (o07_Player.yscale * 16);
                    
                    if ((o07_Player.y > (camera_get_view_y(view_get_camera(0)) + 108) && o07_Player.flip == false) || (o07_Player.y < (camera_get_view_y(view_get_camera(0)) + 108) && o07_Player.flip == true))
                        scrollSpeed = 8;
                }
            }
        }
        
        if (abs(o07_Player.vspd) >= 10)
        {
            scrollOffset = sign(o07_Player.vspd);
            scrollSpeed = 16;
        }
        
        if (scrollSpeed == 8)
            _floorColl = false;
        
        if (scrollSpeed == 0)
        {
            if ((o07_Player.y > (camera_get_view_y(view_get_camera(0)) + 108) && o07_Player.flip == false && o07_Player.vspd > 0) || (o07_Player.y < (camera_get_view_y(view_get_camera(0)) + 108) && o07_Player.flip == true && o07_Player.vspd < 0) || _senseDangerBelow)
                scrollSpeed = 6;
        }
        
        if ((scrollSpeed == 0 && ((o07_Player.flip && o07_Player.vspd > 0 && o07_Player.y > (camera_get_view_y(view_get_camera(0)) + 172.8)) || (!o07_Player.flip && o07_Player.vspd < 0 && o07_Player.y < (camera_get_view_y(view_get_camera(0)) + 43.2)))) || scrollSpeed == 3)
        {
            scrollSpeed = 3;
            set_yview(approach(camera_get_view_y(view_get_camera(0)), o07_Player.y - 108, scrollSpeed));
        }
        
        if (sign(o07_Player.vspd) == o07_Player.yscale && (((camera_get_view_y(view_get_camera(0)) + o07_Player.yscale) > camera_get_view_y(view_get_camera(0)) && o07_Player.y > (o07_Player.yLand + 16 + (32 * _floorColl))) || ((camera_get_view_y(view_get_camera(0)) + o07_Player.yscale) < camera_get_view_y(view_get_camera(0)) && o07_Player.y < (o07_Player.yLand - 16 - (32 * _floorColl))) || (o07_Player.holdUp && o07_Player.yscale == -1 && _airDist > 8) || (o07_Player.holdDown && o07_Player.yscale == 1 && _airDist > 8) || _senseDangerBelow || abs(o07_Player.vspd) >= 10))
            set_yview(approach(camera_get_view_y(view_get_camera(0)), (o07_Player.y - 108) + (64 * scrollOffset), scrollSpeed));
        
        if (instance_exists(o07_eBossX_Phase3))
        {
            var _camx = camera_get_view_x(view_get_camera(0));
            set_xview(approach(_camx, o07_Player.x - 192, 4));
        }
        else
        {
            set_xview(o07_Player.x - 192);
        }
    }
    else
    {
        scrollSpeed = 0;
        scrollOffset = 0;
        
        if (o07_Player.hspd != 0 && !o07_Player.fire1)
        {
            if (abs(o07_Player.y - (camera_get_view_y(view_get_camera(0)) + 108)) > 64)
                set_yview(approach(camera_get_view_y(view_get_camera(0)), o07_Player.y - 108, 1));
            else if (abs(o07_Player.y - (camera_get_view_y(view_get_camera(0)) + 108)) > 32)
                set_yview(approach(camera_get_view_y(view_get_camera(0)), o07_Player.y - 108, 0.5));
        }
        
        scrollSpeed *= 0.8;
        
        with (o07_Player)
        {
            if (lookCount > lookCountThresh)
                set_yview(approach(camera_get_view_y(view_get_camera(0)), y - 194.4, 4));
            else if (lookCount < -lookCountThresh)
                set_yview(approach(camera_get_view_y(view_get_camera(0)), y + 216, 4));
        }
        
        set_xview(o07_Player.x - 192);
    }
    
    if (!cutsceneActive)
    {
        if (camera_get_view_y(view_get_camera(0)) >= (o07_Player.y - 32))
            set_yview(o07_Player.y - 32);
        else if ((camera_get_view_y(view_get_camera(0)) + screenHeight) <= (o07_Player.y + 32))
            set_yview((o07_Player.y + 32) - screenHeight);
    }
    
    if (o07__Game.state == 0 && areaHeight <= screenHeightEx)
        set_yview(areaY);
    
    set_view(clamp(floor(camera_get_view_x(view_get_camera(0))), areaX, (areaX + areaWidth) - screenWidth), clamp(floor(camera_get_view_y(view_get_camera(0))), areaY + _areaYBuffer, (areaY + areaHeight) - screenHeight));
    
    if (instance_exists(o07_eBossFlip))
        o07__Game.bossHP = o07_eBossFlip.hp;
}
