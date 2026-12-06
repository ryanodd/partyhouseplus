function scrInputClearButtons()
{
    fire1 = false;
    fire2 = false;
    fire1pressed = false;
    fire2pressed = false;
    fire1released = false;
    fire2released = false;
    holdUp = false;
    holdDown = false;
    holdLeft = false;
    holdRight = false;
    pressUp = false;
    pressDown = false;
    pressLeft = false;
    pressRight = false;
    pressStart = false;
    
    if (global.paused)
        keyboard_clear(vk_enter);
}
