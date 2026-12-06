function scr45_OctavioScenes()
{
    if ((floor(in_cutscene) == 1 || floor(in_cutscene) == 4) && on_ground)
    {
        blinkToggle = true;
        sprite_index = s45_pAsimovWalk;
        hspd = 0;
        vspd = 0;
        
        if ((in_cutscene % 1) < 0.5)
        {
            in_cutscene += 0.01;
            sprite_index = s45_pAsimovStand;
        }
        else if (floor(in_cutscene) == 1)
        {
            if (abs(o45_aForklift.x - x) <= 64)
                in_cutscene = 2;
            
            faceLeft = true;
            x -= 2;
        }
        else
        {
            faceLeft = false;
            x += 2;
            return true;
        }
        
        return true;
    }
    else if (in_cutscene >= 2 && in_cutscene <= 3)
    {
        blinkToggle = true;
        in_cutscene = approach(in_cutscene, 3, 0.05);
        hspd = 0;
        vspd = 0;
        
        if (in_cutscene == 3)
        {
            if (!sfxTrig)
            {
                with (o45__Game)
                    scrSfx(soundForklift, 70);
                
                sfxTrig = true;
            }
            
            with (o45_aForklift)
            {
                if (!crashed)
                {
                    if (!place_meeting(x + 20, y + 1, obj_floor))
                    {
                        if (place_meeting(xprevious + 20, y + 1, obj_floor) && y == ystart)
                            vspd = -2;
                        
                        vspd += 0.2;
                    }
                    else
                    {
                        vspd = 0;
                    }
                    
                    hspd = approach(hspd, 5, 0.1);
                    x += hspd;
                    y = min(y + vspd, ystart + 16);
                    
                    if (place_meeting(x - 16, y, obj_floor) && x > (xstart + 80))
                    {
                        with (o45__Game)
                            scrSfx(soundWallExplode, 70);
                        
                        crashed = true;
                        hspd = -2;
                        vspd = -2;
                        y -= 1;
                        
                        for (var _f = 0; _f < 12; _f++)
                        {
                            var _x = 2256 + ((_f % 3) * 16) + 8;
                            var _y = 112 + ((_f div 3) * 16) + 24;
                            var _t = tile_add(bg45_CyberOwls, 16, 0, 16, 16, _x - 8, _y - 8, 900);
                            
                            repeat (3)
                            {
                                with (instance_create(_x + rng_random_int(-8, 8), _y + rng_random_int(-8, 8), oFX_Delay))
                                {
                                    createAni = 0.5;
                                    createSpr = scrChoose(sFX_ExplosionBig, sFX_ExplosionSmall);
                                    createSpd = 0;
                                    createDir = rng_random_int(0, 180);
                                    alarm[0] = _f * 2;
                                }
                            }
                        }
                    }
                }
                else
                {
                    if (place_meeting(x, y + 1, obj_floor) && vspd > 0)
                    {
                        hspd = 0;
                        vspd = 0;
                        other.in_cutscene = 4;
                        other.x += 8;
                        other.y += 16;
                        other.vspd = -4;
                        exit;
                    }
                    
                    if (!place_meeting(x, y + 1, obj_floor))
                        vspd += 0.2;
                    
                    x += hspd;
                    y += vspd;
                }
                
                y = min(y, ystart + 16);
            }
            
            sprite_index = s45_AsimovRide;
            x = o45_aForklift.x + 16;
            y = o45_aForklift.y + 16;
            faceLeft = false;
        }
        else
        {
            sprite_index = s45_pAsimovJump;
            x = lerp(xstart, o45_aForklift.x + 32, in_cutscene - 2);
            y = lerp(ystart, o45_aForklift.y + 32, in_cutscene - 2 - lengthdir_y(1, (in_cutscene - 2) * 180));
            o45_aForklift.hspd = 0;
            o45_aForklift.vspd = 0;
        }
        
        xprevious = x;
        yprevious = y;
        return true;
    }
    else if (floor(in_cutscene) == 5)
    {
        sprite_index = s45_pAsimovWalk;
        hspd = 0;
        vspd = 0;
        x = lerp(-32, 64, in_cutscene - 5);
        y = 1272;
        in_cutscene = min(in_cutscene + 0.020833333333333332, 6);
        
        if (in_cutscene == 6)
            in_cutscene = 0;
        
        return true;
    }
    else if (floor(in_cutscene) >= 7 && floor(in_cutscene) <= 8)
    {
        blinkToggle = true;
        
        if (on_ground)
        {
            vspd = 0;
            hspd = 0;
            in_cutscene = min(in_cutscene + 0.01, 8);
            var _door = -4;
            
            with (o45_as_ElevatorDoor)
            {
                if (scrOnScreenEx(16))
                    _door = id;
            }
            
            if (_door == -4)
            {
                with (o45__aWarp)
                    _door = id;
            }
            
            if (_door == -4)
            {
                in_cutscene = 0;
                return false;
            }
            
            if (floor(in_cutscene) == 8)
            {
                sprite_index = s45_pAsimovWalk;
                image_speed = 0.2;
                x = approach(x, _door.x + 24, 2);
            }
            else
            {
                sprite_index = s45_pAsimovStand;
            }
            
            if ((_door.x + 24) < x)
                faceLeft = true;
            else
                faceLeft = false;
            
            if (place_meeting(x, y, _door))
                in_cutscene = 0;
            
            return true;
        }
    }
    else if (floor(in_cutscene) == 10)
    {
        blinkToggle = true;
        sprite_index = s45_pAsimovJump;
        hspd = 0;
        vspd = 0;
        y = min(lerp(o45__Game.areaY - 32, o45__Game.areaY + 216 + 32, in_cutscene - 10), 1288);
        in_cutscene = min(in_cutscene + 0.015625, 11);
        
        if (in_cutscene == 11)
        {
            in_cutscene = 0;
        }
        else if (y == 1288)
        {
            sprite_index = s45_pAsimovCrouching;
            image_index = 1;
        }
        else
        {
            sprite_index = s45_pAsimovJump;
        }
        
        return true;
    }
    else
    {
        return false;
    }
}
