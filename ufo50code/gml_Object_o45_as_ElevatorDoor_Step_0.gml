switch (o45__Game.currLevel)
{
    case 1:
        var _go = scrOnScreenEx(-16) && !place_meeting(x, y, o45_BreakCrate);
        
        if (_go)
        {
            with (o45__EnemyMoveable)
            {
                if (scrOnScreenEx(16))
                    _go = false;
            }
        }
        
        if (_go)
        {
            image_index = min(image_index + 0.2, 3);
            
            if (image_index == 3 && !place_meeting(x, y, o45__pAsimov) && scrOnScreenEx(16))
            {
                with (o45__pAsimov)
                {
                    if (in_cutscene < 7)
                        in_cutscene = 7;
                }
            }
            
            if (!sfxTrig && image_index >= 2)
            {
                with (o45__Game)
                    scrSfx(soundElevatorDoor, 70);
                
                sfxTrig = true;
            }
        }
        
        break;
    
    case 2:
        if (!verify(o45_as_ElevatorRoom))
            instance_create(o45__Game.areaX, o45__Game.areaY, o45_as_ElevatorRoom);
        
        if (o45_as_ElevatorRoom.elevator_spawn_number < 15)
        {
            image_index = 1;
        }
        else
        {
            var _go = image_index > 0 && o45_as_ElevatorRoom.elevator_speed == 0;
            
            if (scrOnScreenEx(-16))
            {
                with (o45__EnemyMoveable)
                {
                    if (scrOnScreenEx(16))
                        _go = false;
                }
            }
            
            if (_go)
            {
                image_index = min(image_index + 0.2, 3);
                
                if (image_index == 3 && !place_meeting(x, y, o45__pAsimov) && scrOnScreenEx(16))
                {
                    with (o45__pAsimov)
                    {
                        if (in_cutscene < 7)
                            in_cutscene = 7;
                    }
                }
                
                if (!sfxTrig && image_index >= 2)
                {
                    with (o45__Game)
                        scrSfx(soundElevatorDoor, 70);
                    
                    sfxTrig = true;
                }
            }
        }
        
        break;
}
