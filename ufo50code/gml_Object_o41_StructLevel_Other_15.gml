if (room == rm41_MicroHexagoria && o41_Game.microAdvanceDirection == 1)
{
    with (o41_BlockBigInvincible)
        instance_destroy();
}

if (room == rm41_MicroHexagonia && o41_Game.microAdvanceDirection == -1)
{
    with (o41_BlockBigInvincible)
        instance_destroy();
    
    with (o41_Hexan4)
        passiveText = scrStringExt("hexan4_p_alt", "*", DIALOGUE_LENGTH, 0);
}

if (room == rm41_MicroEastAlgea && o41_Game.microAdvanceDirection == -1)
{
    with (o41_BlockBigInvincible)
        instance_destroy();
}

if (o41_Game.microAdvanceDirection != 0)
{
    with (o41_Mini)
    {
        event_user(0);
        
        if (o41_Game.microAdvanceDirection == 1)
            x = 16;
        else
            x = room_width - 16;
        
        y = o41_Game.microTraverseY;
        
        if (room == rm41_MicroLamp4)
            y += 1184;
        
        while (collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, oJPlat___Wall, 0, 0))
            y--;
        
        while (bbox_top < other.ceilHeight)
            y++;
        
        while (collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, oJPlat___Wall, 0, 0))
            y++;
        
        aX = x;
        aY = y;
    }
}

if (o41_Game.microDoorX != 0 || o41_Game.microDoorY != 0)
{
    if (o41_Game.microDoorNum == -1)
    {
        with (o41_Mini)
        {
            x = o41_Game.microDoorX;
            y = o41_Game.microDoorY;
            aX = x;
            aY = y;
        }
    }
    else
    {
        with (o41_Mini)
        {
            x = o41_Game.microDoorX;
            y = o41_Game.microDoorY;
            
            with (o41__DoorMicroRoom)
            {
                if (num == o41_Game.microDoorNum)
                {
                    other.x = x;
                    other.y = y + 3;
                }
            }
            
            aX = x;
            aY = y;
        }
    }
    
    o41_Game.microDoorX = 0;
    o41_Game.microDoorY = 0;
    o41_Game.microDoorNum = -1;
}
