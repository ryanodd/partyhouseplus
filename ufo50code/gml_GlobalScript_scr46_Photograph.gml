function scr46_Photograph(arg0, arg1)
{
    if (place_meeting(x, y, arg0))
    {
        var eNum = instance_number(arg0);
        
        for (var i = 0; i < eNum; i++)
        {
            var target = instance_find(arg0, i);
            
            if (place_meeting(x, y, target))
            {
                with (target)
                {
                    if ((invincible == 0 || invincible == 3) && x < (camera_get_view_x(view_get_camera(0)) + 384))
                    {
                        if (image_speed != 0)
                        {
                            image_speed_photo = image_speed;
                            image_speed = 0;
                        }
                        
                        tPhoto = 0;
                        photoBy = arg1;
                        photoed = true;
                    }
                }
            }
        }
    }
}
