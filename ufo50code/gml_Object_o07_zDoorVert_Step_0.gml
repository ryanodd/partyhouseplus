if (verify(o07_Player) && verify(o07__Game))
{
    var _makeBlock = false;
    var _killBlock = false;
    
    if (o07__Game.bossActive)
    {
        if (sprite_index == s07_DoorVert)
        {
            image_index = approach(image_index, 0, 0.2);
            
            if (image_index == 0)
                sprite_index = s07_DoorVert_Lock;
        }
        
        _makeBlock = true;
    }
    else if (abs(o07_Player.x - (x + 32)) < 48 && abs(o07_Player.y - (y + 32)) < 96)
    {
        if (sprite_index == s07_DoorVert_Lock)
        {
            sprite_index = s07_DoorVert;
            image_index = 0;
        }
        else
        {
            image_index = approach(image_index, 4, 0.2);
        }
        
        _killBlock = true;
    }
    else
    {
        if (sprite_index == s07_DoorVert_Lock)
        {
            sprite_index = s07_DoorVert;
            image_index = 0;
        }
        else
        {
            image_index = approach(image_index, 0, 0.2);
        }
        
        _makeBlock = true;
    }
    
    if (_makeBlock)
    {
        if (!place_meeting(x, y, o07_Player))
        {
            if (!position_meeting(x, y, o07_zDoorBlock))
                instance_create(x, y, o07_zDoorBlock);
            
            if (!position_meeting(x + 32, y, o07_zDoorBlock))
                instance_create(x + 32, y, o07_zDoorBlock);
        }
    }
    
    if (_killBlock)
    {
        if (position_meeting(x, y, o07_zDoorBlock))
        {
            with (instance_position(x, y, o07_zDoorBlock))
                instance_destroy();
        }
        
        if (position_meeting(x + 32, y, o07_zDoorBlock))
        {
            with (instance_position(x + 32, y, o07_zDoorBlock))
                instance_destroy();
        }
    }
}
