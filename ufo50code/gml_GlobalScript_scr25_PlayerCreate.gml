function scr25_PlayerCreate()
{
    class = 1;
    isCPU = false;
    image_speed = 0.2;
    state = 0;
    frameSkip = true;
    menuDelay = 0;
    scrInputClear();
    faceLeft = false;
    xVel = 0;
    yVel = 0;
    MENU_SURRENDER = 1;
    MENU_HOLD = 2;
    MENU_FOLLOW = 3;
    MENU_INSTINCT = 4;
    MENU_SOLDIER_FOLLOW = 5;
    MENU_MAKE_WORKERS = 6;
    MENU_MAKE_SOLDIERS = 7;
    MENU_SOLDIER_HOLD = 8;
    MENU_SOLDIER_INSTINCT = 9;
    menuOn = false;
    sel = 0;
    makeSoldiers = false;
    
    with (o25__AntQueen)
    {
        if (type == other.type)
            other.makeSoldiers = makeSoldiers;
    }
}
