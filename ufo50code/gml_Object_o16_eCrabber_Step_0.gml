if (state == 0)
{
    if (t++ >= 30)
    {
        t = 0;
        
        if (scrIRandomRange(0, srand) == 0)
        {
            srand = 4;
            sdir = scrChoose(-1, 1);
            image_index = 2;
            state = 20;
        }
        else
        {
            srand--;
            dir = scrChoose(-1, 1);
            
            while (instance_place(x + (16 * dir), y, oBlockPar) || !instance_place(x + (16 * dir), y - 1, oBlockPar))
                dir = scrChoose(-1, 1);
            
            state = 10;
        }
    }
}
else if (state == 10)
{
    if (t++ >= 3)
    {
        t = 0;
        x += (dir * 2);
        
        if (image_index == 0)
            image_index = 1;
        else
            image_index = 0;
        
        if (step++ >= 7)
        {
            step = 0;
            state = 0;
        }
    }
}
else if (state == 20)
{
    if (t++ >= 10)
    {
        t = 0;
        
        if (instance_number(o16_Bullet06) < 6)
        {
            var _xview = camera_get_view_x(view_get_camera(0));
            
            if ((x + 8) > _xview && (x + 8) < (_xview + 384))
            {
                var _yview = camera_get_view_y(view_get_camera(0));
                
                if ((y + 8) > _yview && (y + 8) < (_yview + 216))
                {
                    var bul = instance_create(x + 8, y + 16, o16_Bullet06);
                    bul.xsp = 0.8 * sdir;
                    bul.ysp = 0.4;
                }
            }
        }
        
        sdir *= -1;
        
        if (step++ == 2)
        {
            step = 0;
            image_index = 0;
            state = 0;
        }
    }
}
