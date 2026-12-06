function scrFlickerExt()
{
    var _alpha;
    
    if (argument_count < 11)
        _alpha = 1;
    else
        _alpha = argument[10];
    
    if (isFlickering)
    {
        flickerTimer++;
        timeSpentFlickering++;
        
        if (flickerFlag)
            numFlickerFrames = argument[4];
        else
            numFlickerFrames = argument[3];
        
        if (flickerTimer >= numFlickerFrames)
        {
            flickerFlag = !flickerFlag;
            flickerTimer = 0;
        }
    }
    else
    {
        flickerFlag = true;
        flickerTimer = 0;
        timeSpentFlickering = 0;
    }
    
    if (flickerFlag && isFlickering)
    {
        if (argument[2] != -1)
        {
            draw_sprite_ext(argument[0], argument[1], argument[5], argument[6], argument[7], argument[8], argument[9], c_white, 1);
            gpu_set_fog(true, argument[2], 0, 0);
            draw_sprite_ext(argument[0], argument[1], argument[5], argument[6], argument[7], argument[8], argument[9], c_white, _alpha);
            gpu_set_fog(false, argument[2], 0, 0);
        }
    }
    else
    {
        draw_sprite_ext(argument[0], argument[1], argument[5], argument[6], argument[7], argument[8], argument[9], c_white, 1);
    }
}
