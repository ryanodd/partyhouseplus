function scr48_Debug()
{
    if (keyboard_check_pressed(ord("0")))
        debugOn = !debugOn;
    
    if (keyboard_check_pressed(ord("1")))
    {
        resources[0]++;
        resources[1]++;
        resources[2]++;
        resources[3]++;
        hpMax = MAX_HP_UPGRADES;
        hp = hpMax;
    }
    
    if (keyboard_check_pressed(ord("2")))
        parts++;
    
    if (keyboard_check_pressed(ord("3")))
        item[0] = scrPlusWrap(item[0], NUM_ITEMS - 1);
    
    if (keyboard_check_pressed(ord("4")))
    {
        with (o48_Spaceman)
        {
            with (o48_Entrance)
            {
                other.x = x + 16;
                other.y = y + 48;
                other.aX = other.x;
                other.aY = other.y;
                o48_Game.pX = xPos;
                o48_Game.pY = yPos;
                
                with (o48_Game)
                    scr48_PositionScreen(other.xPos, other.yPos);
            }
        }
        
        scr48_SetVisibility();
    }
    
    if (keyboard_check_pressed(ord("5")))
    {
        var newItem = instance_create(camera_get_view_x(view_get_camera(0)) + 96, camera_get_view_y(view_get_camera(0)) + 96, o48_Item);
        
        with (newItem)
        {
            xPos = other.pX;
            yPos = other.pY;
            image_index = scrIRandomRange(0, other.NUM_ITEMS - 1);
        }
    }
    
    if (keyboard_check_pressed(ord("6")))
        timer += 10000;
}
