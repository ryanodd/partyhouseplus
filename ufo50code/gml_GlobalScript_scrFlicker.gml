function scrFlicker(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
{
    if (arg0.isFlickering)
    {
        arg0.flickerTimer++;
        arg0.timeSpentFlickering++;
        
        if (flickerFlag)
            numFlickerFrames = arg3;
        else
            numFlickerFrames = arg2;
        
        if (arg0.flickerTimer >= numFlickerFrames)
        {
            arg0.flickerFlag = !arg0.flickerFlag;
            arg0.flickerTimer = 0;
        }
    }
    else
    {
        arg0.flickerFlag = true;
        arg0.flickerTimer = 0;
        arg0.timeSpentFlickering = 0;
    }
    
    if (!(flickerFlag && isFlickering))
    {
        draw_sprite_ext(arg0.sprite_index, arg0.image_index, arg4, arg5, arg6, arg7, arg8, c_white, 1);
    }
    else if (arg1 != -1)
    {
        gpu_set_fog(true, arg1, 0, 0);
        draw_sprite_ext(arg0.sprite_index, arg0.image_index, arg4, arg5, arg6, arg7, arg8, c_white, 1);
        gpu_set_fog(false, arg1, 0, 0);
    }
}
