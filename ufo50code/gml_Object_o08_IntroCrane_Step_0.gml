if (state == 0)
{
    if (!sfxTrig)
    {
        with (o08_Mas)
            scrSfx(soundIntroCraneLoop, 50, true);
        
        sfxTrig = true;
    }
    
    var _ystop = camera_get_view_y(view_get_camera(0)) - 48;
    
    if (y >= _ystop)
    {
        with (o08_Mas)
            scrSfx(soundIntroCraneOpen, 50);
        
        y = _ystop;
        vspeed = 0;
        image_index = 1;
        state = 1;
    }
    
    with (o08_IntroUFO)
    {
        x = other.x;
        y = other.y + other.ufoYpos;
    }
}
else if (state == 1)
{
    if ((++t % 30) == 0)
    {
        with (o08_Mas)
            scrSfx(soundIntroCraneLoop, 50, true);
        
        sfxTrig = false;
        vspeed = -2;
        state = 2;
    }
}
else if (state == 2)
{
    if (!sfxTrig && y <= (origY + 30))
    {
        with (o08_Mas)
            mute(soundIntroCraneLoop);
        
        sfxTrig = true;
    }
    
    if (y <= origY)
    {
        with (o08_Mas)
            scrSfx(soundIntroTakeoff, 50);
        
        with (o08_IntroUFO)
        {
            image_speed = 0.2;
            state = 1;
        }
        
        visible = false;
        state = 3;
    }
}
else if (state == 3)
{
    if ((++t % 150) == 0)
        state = 4;
}
