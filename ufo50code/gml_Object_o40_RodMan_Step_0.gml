if (state == 1)
{
    if (t++ == 20)
    {
        t = 0;
        xx = camera_get_view_x(view_get_camera(0)) + 176;
        yy = camera_get_view_y(view_get_camera(0)) + 32;
        mode = 0;
        
        with (o40_Mas)
        {
            if (itemBank[ITEM_ROD])
                other.mode = 1;
        }
        
        selCurr = 0;
        state = 2;
    }
}
else if (state == 2)
{
    scrGetInput(0);
    
    if (pressLeft || pressRight)
    {
        if (selCurr == 0)
            selCurr = 1;
        else
            selCurr = 0;
    }
    
    if (fire2pressed)
    {
        if (selCurr == 0)
        {
            if (mode == 0)
            {
                holdingBloodSword = false;
                
                with (o40_Mas)
                {
                    if (itemBank[ITEM_BLOOD_SWORD])
                        other.holdingBloodSword = true;
                    
                    scr40_Item(ITEM_ROD);
                }
            }
            else
            {
                with (o40_Mas)
                {
                    itemBank[ITEM_ROD] = false;
                    
                    if (other.holdingBloodSword)
                        scr40_Item(ITEM_BLOOD_SWORD);
                }
                
                with (oPlayer)
                {
                    weapon = 0;
                    
                    if (other.holdingBloodSword)
                        attPower = 2;
                    else
                        attPower = 1;
                }
            }
        }
        
        with (oPlayer)
            state = 0;
        
        state = 4;
    }
}
else if (state == 4)
{
    if (!place_meeting(x, y, oPlayer))
        state = 0;
}
