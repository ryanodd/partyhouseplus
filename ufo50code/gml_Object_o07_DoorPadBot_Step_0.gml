if (o07__Game.state == 0)
{
    var player = instance_place(x, y + yCheck, o07_Player);
    var door = -4;
    
    if (instance_exists(player) && !o07__Game.bossActive)
    {
        if (player.on_ground && !active)
        {
            img = 1;
            active = true;
            
            if (object_index == o07_DoorPadTop)
                door = instance_place(x, y + 16, o07_zDoor);
            else
                door = instance_place(x, y - 16, o07_zDoor);
            
            with (door)
            {
                if (state == 0 && lockLevel <= o07__Game.clearanceLevel)
                {
                    with (o07__Game)
                        scrSfx(soundDoorOkay, 40, false, false);
                    
                    state = 1;
                    image_index = 0;
                    var doorBlock = instance_nearest(x - 32, y, o07_zDoorBlock);
                    
                    if (distance_to_object(doorBlock) < 96)
                    {
                        with (doorBlock)
                            alarm[0] = 8;
                    }
                    
                    doorBlock = instance_nearest(x + 64 + 32, y, o07_zDoorBlock);
                    
                    if (distance_to_object(doorBlock) < 96)
                    {
                        with (doorBlock)
                            alarm[0] = 8;
                    }
                    
                    exit;
                }
                else if (state == 3)
                {
                    other.active = false;
                }
                else if (lockLevel > o07__Game.clearanceLevel && other.img != 3)
                {
                    with (o07__Game)
                        scrSfx(soundDoorNope, 40, false, false);
                    
                    other.img = 3;
                }
            }
        }
    }
    else if (o07__Game.bossActive)
    {
        active = false;
        img = 2;
    }
    else
    {
        if (img == 3)
            active = false;
        
        img = 0;
    }
    
    if (active && img == 0 && o07__Game.state == UnknownEnum.Value_0)
    {
        if (object_index == o07_DoorPadTop)
            door = instance_place(x, y + 16, o07_zDoor);
        else
            door = instance_place(x, y - 16, o07_zDoor);
        
        with (door)
        {
            if (state == 2)
            {
                other.active = false;
                state = 3;
                sprite_index = s07_DoorClose;
                image_index = 0;
                var doorBlock = instance_nearest(x - 32, y, o07_zDoorBlock);
                
                if (distance_to_object(doorBlock) < 96)
                {
                    with (doorBlock)
                        instance_destroy();
                }
                
                doorBlock = instance_nearest(x + 64 + 32, y, o07_zDoorBlock);
                
                if (distance_to_object(doorBlock) < 96)
                {
                    with (doorBlock)
                        instance_destroy();
                }
                
                with (instance_create(x, y, o07_zDoorBlock))
                    visible = false;
                
                with (instance_create(x + 32, y, o07_zDoorBlock))
                    visible = false;
            }
        }
    }
}

enum UnknownEnum
{
    Value_0
}
