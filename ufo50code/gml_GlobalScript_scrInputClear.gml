function scrInputClear()
{
    holdUp = false;
    holdDown = false;
    holdLeft = false;
    holdRight = false;
    pressUp = false;
    pressDown = false;
    pressLeft = false;
    pressRight = false;
    fire1 = false;
    fire2 = false;
    fire1pressed = false;
    fire2pressed = false;
    fire1released = false;
    fire2released = false;
    pressStart = false;
    
    if (argument_count == 0 || argument[0] == true)
    {
        for (var p = 0; p <= 1; p++)
        {
            joyTiltV[p] = 0;
            joyTiltH[p] = 0;
            joyTiltAny[p] = 0;
        }
    }
    
    if (global.paused)
    {
        keyboard_clear(vk_enter);
        keyboard_clear(vk_up);
        keyboard_clear(vk_down);
        keyboard_clear(vk_left);
        keyboard_clear(vk_right);
    }
}
