function scr45_EngleStage2()
{
    switch (timer / 120)
    {
        case 1:
            with (instance_create(areaX - 32, areaY + 160, o45_eSki))
                state = 1;
            
            break;
        
        case 2:
            with (instance_create(areaX - 32, areaY + 160, o45_eSki))
            {
                state = 1;
                fg_bg = -1;
            }
            
            with (instance_create(areaX - 16, areaY + 160, o45_eSki))
            {
                state = 1;
                fg_bg = 1;
            }
            
            break;
        
        case 3:
            obj = instance_create(camera_get_view_x(view_get_camera(0)) + 384 + 128, areaY + 164, o45_eFinalTank);
            obj.state = 5;
            break;
    }
}
