function scr07_CheckPlayerInteract()
{
    if (pressUp)
    {
        if (on_ground)
            yLandPrev = yLand;
        
        if (flip)
        {
            if (on_ground)
            {
                var teleporter = instance_place(x, y - 16, o07_Teleporter);
                
                if (verify(teleporter))
                {
                    muteBGM();
                    
                    with (o07__Game)
                        scrSfx(soundTeleportOut, 80);
                    
                    hspd = 0;
                    sprite_index = s07_pTeleExit;
                    image_index = 0;
                    x = teleporter.x + 16;
                    return true;
                }
            }
        }
        else if (on_ground)
        {
            var door = instance_position(x, y, o07_DoorIn);
            
            if (verify(door))
            {
                with (o07__Game)
                    scrSfx(soundDoorInOpen, 80);
                
                hspd = 0;
                
                with (door)
                    sprite_index = s07_DoorInOpen;
                
                sprite_index = s07_pWalkIn;
                x = door.x + 16;
                return true;
            }
            else
            {
                var save = instance_position(x, y + 16, o07_SaveStation);
                
                if (verify(save))
                {
                    muteBGM();
                    
                    with (o07__Game)
                        scrSfx(soundSaveStationEnter, 80);
                    
                    o07__Game.mapRoom = room;
                    
                    with (save)
                    {
                        sprite_index = s07_SaveStationOn;
                        var shell = instance_nearest(x, y, o07_SaveShell);
                        
                        if (verify(shell))
                        {
                            with (shell)
                            {
                                if (sprite_index == s07_SaveShell)
                                {
                                    sprite_index = s07_SaveShellClose;
                                    depth = 99;
                                }
                            }
                        }
                    }
                    
                    x = save.x + 16;
                    y = save.y + 33;
                    sprite_index = s07_pFace;
                    image_speed = 0;
                    hspd = 0;
                    
                    with (o07_pDrone)
                        instance_destroy();
                    
                    with (o07_pShadow)
                        instance_destroy();
                    
                    return true;
                }
                else
                {
                    var term = instance_position(x, y, o07_Terminal);
                    
                    if (verify(term))
                    {
                        with (o07__Game)
                            scrSfx(soundTerminalRead, 50);
                        
                        x = term.x + 16;
                        y = term.y + 33;
                        
                        with (term)
                            event_user(0);
                    }
                }
            }
        }
    }
    else if (pressDown)
    {
        if (on_ground)
            yLandPrev = yLand;
        
        if (!flip)
        {
            if (on_ground)
            {
                var teleport = instance_place(x, y + 16, o07_Teleporter);
                
                if (verify(teleport))
                {
                    muteBGM();
                    
                    with (o07__Game)
                        scrSfx(soundTeleportOut, 80);
                    
                    hspd = 0;
                    sprite_index = s07_pTeleExit;
                    image_index = 0;
                    x = teleport.x + 16;
                    return true;
                }
            }
        }
    }
    
    return false;
}
