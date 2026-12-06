if (keyboard_check_pressed(ord("0")))
{
    with (o25_MapBlocker)
        instance_destroy();
}

if (keyboard_check_pressed(ord("1")))
{
    with (o25_AntRed)
        instance_destroy();
    
    with (o25_AntRedQueen)
        instance_destroy();
}

if (keyboard_check_pressed(ord("9")))
{
    musicTrig = false;
    state = 101;
    substate = 0;
    miscCount = 60;
    areaX = 768;
    areaY = 896;
    areaWidth = screenWidth * 2;
    areaHeight = screenHeight;
    set_view(areaX, areaY);
}
