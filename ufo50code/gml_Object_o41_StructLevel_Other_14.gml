if (!verify(o41_Game))
    exit;

with (o41_Nomad)
{
    if (!o41_Game.microInterior)
    {
        if (zone == ZONE_UPPER_BOOKCASE || zone == ZONE_LOWER_BOOKCASE || zone == ZONE_MOLD || zone == ZONE_SNOW_GLOBE)
        {
            if (collision_rectangle(bbox_left - 96, 0, bbox_right + 96, room_height, o41_DoorMicro, 0, 1))
            {
                instance_destroy();
            }
            else if (!collision_rectangle(bbox_left - 8, bbox_top, bbox_right + 8, bbox_bottom, o41_BlockBigInvincible, 0, 1))
            {
                with (oJPlat____Floor)
                {
                    if (id != other.id && bboxRight() >= (other.x - 24) && bbox_left < (other.x + 24) && bboxBottom() < 480)
                        instance_destroy();
                }
                
                with (o41__PickupCreature)
                {
                    if (id != other.id && bboxRight() >= (other.x - 48) && bbox_left < (other.x + 48) && bboxBottom() < 480)
                        instance_destroy();
                }
                
                y = 16;
                aY = y;
                instance_create(x - 24, 416, o41_MoldokMushroom);
            }
        }
        
        if (zone == ZONE_DOORKNOB)
        {
            if (collision_rectangle(bbox_left - 96, 0, bbox_right + 96, room_height, o41_DoorMicro, 0, 1))
            {
                instance_destroy();
            }
            else
            {
                with (oJPlat___Wall)
                {
                    if (object_index != o41_BlockBigInvincible)
                    {
                        if (bboxRight() >= (other.x - 24) && bbox_left < (other.x + 24) && bboxBottom() < 480)
                            instance_destroy();
                    }
                }
            }
        }
        
        if (zone == ZONE_RIGHT_POT)
        {
            if (collision_rectangle(bbox_left - 96, 0, bbox_right + 96, room_height, o41_DoorMicro, 0, 1))
            {
                instance_destroy();
            }
            else
            {
                with (oJPlat___Wall)
                {
                    if (object_index != o41_BlockBigInvincible)
                    {
                        if (bboxRight() >= (other.x - 24) && bbox_left < (other.x + 24) && bboxBottom() < 480)
                            instance_destroy();
                    }
                }
            }
        }
    }
    else
    {
        instance_destroy();
    }
}

with (o41_GuardTower)
{
    if (collision_rectangle(bbox_left - 96, 0, bbox_right + 96, room_height, o41_DoorMicro, 0, 1))
        instance_destroy();
    
    if (o41_Game.microInterior)
        instance_destroy();
}

with (o41_GuardTower)
{
    with (oJPlat____Floor)
    {
        if (object_index != o41_BlockBigInvincible)
        {
            if (id != other.plat1 && id != other.plat2 && bboxRight() >= (other.x - 24) && bbox_left < (other.x + 64 + 24) && bboxBottom() < 480)
                instance_destroy();
        }
    }
}

with (o41_MoldWeedTree)
{
    if (collision_rectangle(bbox_left - 96, 0, bboxRight() + 96, room_height, o41_DoorMicro, 0, 1))
        instance_destroy();
}

with (o41_MoldWeedTree)
{
    x -= 16;
    y = 448;
    
    with (oJPlat____Floor)
    {
        if (object_index != o41_BlockBigInvincible)
        {
            if (bboxRight() >= (other.x - 24) && bbox_left < (other.x + 64 + 24) && bboxBottom() < 480)
                instance_destroy();
        }
    }
    
    var fruit = instance_create(x, y - 8, o41_MoldFruit);
    
    with (fruit)
    {
        rot = 270;
        gravityOn = false;
    }
    
    fruit = instance_create(x - 8, y + 8, o41_MoldFruit);
    
    with (fruit)
        gravityOn = false;
    
    fruit = instance_create(x + 24, y + 8, o41_MoldFruit);
    
    with (fruit)
    {
        gravityOn = false;
        flip = true;
    }
    
    with (o41_MoldFruit)
    {
        if (instance_place(x, y, oJPlat___Wall))
            instance_destroy();
    }
}

scr41_SetMicroSeed(11);
rollArray = false;

for (var i = 0; i < (room_width / 8); i++)
{
    var roll = scrIRandomRange(1, 100);
    rollArray[i] = roll;
}

for (var i = 0; i < (room_width / 8); i++)
{
    var regionalCreature = scr41_GetRegionalCreature(rollArray[i]);
    
    if (regionalCreature != -4)
    {
        with (o41__PickupCreature)
        {
            if (x == (8 * i) && canReplace)
            {
                instance_create(x, y, regionalCreature);
                instance_destroy();
            }
        }
    }
}

scr41_SetMicroSeed(13);
rollArray = false;

for (var i = 0; i < (room_width / 16); i++)
{
    var roll = scrIRandomRange(1, 100);
    rollArray[i] = roll;
}

for (var i = 0; i < (room_width / 16); i++)
{
    var regionalPickup = scr41_GetRegionalPickup(rollArray[i]);
    
    if (regionalPickup != -4)
    {
        with (o41_BlockMicro)
        {
            if (x == (16 * i))
            {
                instance_create(x, y, regionalPickup);
                instance_destroy();
            }
        }
    }
}

if (o41_Game.microInterior && !levelPlan)
{
    if (abs(o41_Game.microInteriorDepth) <= 3)
    {
        var numStars = min(6, abs(o41_Game.microInteriorDepth));
        
        if (microMapRight == MICROMAP_WALL)
        {
            for (var i = 0; i < numStars; i++)
                instance_create(room_width - 64 - (32 * i), 224, o41_StarSmall);
        }
        else if (microMapLeft == MICROMAP_WALL)
        {
            for (var i = 0; i < numStars; i++)
                instance_create(48 + (32 * i), 224, o41_StarSmall);
        }
    }
    else if (microMapRight == MICROMAP_WALL)
    {
        instance_create(room_width - 64 - 64, 224, o41_StarBig);
    }
    else if (microMapLeft == MICROMAP_WALL)
    {
        instance_create(112, 224, o41_StarBig);
    }
}

with (o41__PickupCreature)
{
    while (collision_rectangle(bbox_left, (bbox_bottom + ADDITIONAL_HEIGHT) - 1, bbox_right, bbox_bottom + ADDITIONAL_HEIGHT, oJPlat____Floor, 0, 1))
    {
        y--;
        aY = y;
        
        if (y < 0)
        {
            instance_destroy();
            break;
        }
    }
    
    if (!flying && !climber && !wallGrabber)
    {
        while (!collision_rectangle(bbox_left, bbox_bottom + ADDITIONAL_HEIGHT, bbox_right, bbox_bottom + 1 + ADDITIONAL_HEIGHT, oJPlat____Floor, 0, 1))
        {
            y++;
            aY = y;
            
            if (y >= room_height)
            {
                instance_destroy();
                break;
            }
        }
    }
}

with (o41__NPC)
{
    while (!collision_rectangle(bbox_left, bbox_bottom + ADDITIONAL_HEIGHT, bbox_right, bbox_bottom + 1 + ADDITIONAL_HEIGHT, oJPlat____Floor, 0, 1))
    {
        y++;
        aY = y;
        
        if (y >= room_height)
        {
            instance_destroy();
            break;
        }
    }
}

with (o41__Pickup)
{
    if (!flying && !climber && gravityOn)
    {
        while (!collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 1, oJPlat____Floor, 0, 1))
        {
            y++;
            aY = y;
            
            if (y >= room_height)
            {
                instance_destroy();
                break;
            }
        }
    }
}

with (o41__Item)
{
    while (!collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 1, oJPlat____Floor, 0, 1))
    {
        y++;
        aY = y;
        
        if (y >= room_height)
        {
            instance_destroy();
            break;
        }
    }
}
