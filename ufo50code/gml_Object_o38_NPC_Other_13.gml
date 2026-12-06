if (stateCursed == 0)
{
    if (tCursed++ >= 210)
    {
        tCursed = 0;
        var e = instance_create((x + 160 + 24) - 12, y + 32 + 24, o38_eeCursed);
        e = instance_create(x + 160 + 24 + 12, y + 32 + 24, o38_eeCursed);
        e.face = -1;
        e.mdir = 1;
        e.image_index = 2;
        stateCursed = 1;
    }
}
else if (stateCursed == 1)
{
    if (tCursed++ >= 60)
    {
        tCursed = 0;
        
        if (instance_number(o38_eeCursed) == 0)
        {
            with (roomDoor)
            {
                image_index = 0;
                active = true;
            }
            
            if (num == 8)
                scr38_NpcItemSet(ITEM_ASSIST_SHOT);
            else
                scr38_NpcItemSet(ITEM_MIRROR_SLASH);
            
            price[0] = 0;
            event_user(1);
            event_user(2);
            stateCursed = 2;
        }
    }
}
