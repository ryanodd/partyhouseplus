event_inherited();

if (on_ground && nudgeCount == 0)
{
    if (hspd > 0)
    {
        if (!instance_place(x - 4, y + 1, obj_floor) && instance_place(x - 20, y + 1, obj_floor))
        {
            x -= 4;
            y += 2;
        }
        else if (!instance_place(x - 3, y + 1, obj_floor) && instance_place(x - 19, y + 1, obj_floor))
        {
            x -= 3;
            y += 2;
        }
        else if (!instance_place(x - 2, y + 1, obj_floor) && instance_place(x - 18, y + 1, obj_floor))
        {
            x -= 2;
            y += 2;
        }
        else if (!instance_place(x - 1, y + 1, obj_floor) && instance_place(x - 17, y + 1, obj_floor))
        {
            x -= 1;
            y += 2;
        }
    }
    else if (hspd < 0)
    {
        if (!instance_place(x + 4, y + 1, obj_floor) && instance_place(x + 20, y + 1, obj_floor))
        {
            x += 4;
            y += 2;
        }
        else if (!instance_place(x + 3, y + 1, obj_floor) && instance_place(x + 19, y + 1, obj_floor))
        {
            x += 3;
            y += 2;
        }
        else if (!instance_place(x + 2, y + 1, obj_floor) && instance_place(x + 18, y + 1, obj_floor))
        {
            x += 2;
            y += 2;
        }
        else if (!instance_place(x + 1, y + 1, obj_floor) && instance_place(x + 17, y + 1, obj_floor))
        {
            x += 1;
            y += 2;
        }
    }
}

if (hp < 1)
{
    if (chargeCount == chargeCountMax)
        scr01_Sacrifice();
    
    muteBGM();
    o01_Game.state = 2;
    o01_Game.alarm[0] = 60 + o01_Game.blackTransitionLength;
    instance_destroy();
}
