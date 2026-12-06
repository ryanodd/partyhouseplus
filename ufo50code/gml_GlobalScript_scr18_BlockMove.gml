function scr18_BlockMove(arg0)
{
    if (moveTimer > 0)
        return false;
    
    if (arg0 == 0)
    {
        deltaX = 1;
        deltaY = 0;
    }
    else if (arg0 == 90)
    {
        deltaX = 0;
        deltaY = -1;
    }
    else if (arg0 == 180)
    {
        deltaX = -1;
        deltaY = 0;
    }
    else if (arg0 == 270)
    {
        deltaX = 0;
        deltaY = 1;
    }
    
    tx = x + 8 + (deltaX * 16);
    ty = y + 8 + (deltaY * 16);
    var obj = instance_position(tx, ty, obj_floor);
    
    if (verify(obj))
        return false;
    
    obj = instance_position(tx, ty, o18_Rocks);
    
    if (verify(obj))
        return false;
    
    obj = instance_position(tx, ty, o18_Door);
    
    if (verify(obj))
    {
        if (!obj.open)
            return false;
    }
    
    obj = instance_position(tx, ty, o18_Frog);
    
    if (verify(obj))
        return false;
    
    obj = instance_position(tx, ty, o18__Block);
    
    if (tx < (camera_get_view_x(view_get_camera(0)) + 112) || tx > ((camera_get_view_x(view_get_camera(0)) + 384) - 16) || ty < (camera_get_view_y(view_get_camera(0)) + 16) || ty > ((camera_get_view_y(view_get_camera(0)) + 216) - 16))
    {
        if (o18__Game.state == 200)
            return true;
        
        return false;
    }
    else if (!verify(obj))
    {
        obj = instance_position(tx, ty, o18__OneWay);
        
        if (verify(obj))
        {
            if ((obj.direction - 180) == arg0)
                return false;
            else if ((arg0 - 180) == obj.direction)
                return false;
        }
        
        return true;
    }
    else if (obj.val <= val)
    {
        if (obj.val == 1 && obj.color == color)
        {
            with (obj)
            {
                if (scr18_BlockMove(arg0))
                    moveTimer = 16;
            }
            
            if (obj.moveTimer == 0)
            {
                if (obj.val == 1)
                {
                    tBlink = 30;
                    moveTimer = 16;
                    add = true;
                    sub = false;
                    val += 1;
                    
                    if (val == 5)
                    {
                        scrSfx(sfx_metal00, 51);
                        color = -1;
                    }
                    else
                    {
                        scrSfx(sfx_special05, 50);
                    }
                    
                    instance_create(obj.x + 8, obj.y + 8, oFX_Pow);
                    
                    with (obj)
                        instance_destroy();
                    
                    return true;
                }
                else
                {
                    return true;
                }
            }
            else
            {
                return true;
            }
        }
        else
        {
            with (obj)
            {
                if (scr18_BlockMove(arg0))
                    moveTimer = 16;
            }
            
            if (obj.moveTimer > 0)
                return true;
        }
    }
    else
    {
        return false;
    }
}
