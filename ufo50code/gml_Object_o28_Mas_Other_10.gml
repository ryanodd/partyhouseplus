if (keyboard_check_pressed(ord("1")))
{
    with (o28_UFO)
        instance_destroy();
    
    with (o28_Egg)
        instance_destroy();
    
    with (o28_Powerup)
        instance_destroy();
    
    t = 0;
    countdown = 4;
    rCount = -1;
    uCount = 0;
    setup = 20;
    currStage++;
    nview = currStage * 384;
}

if (keyboard_check_pressed(ord("2")))
{
    with (oUFO)
        lap = 7;
}

if (keyboard_check_pressed(ord("6")))
    setup = 95;

if (keyboard_check_pressed(ord("8")))
{
    winState = 0;
    t = 0;
    setup = 30;
    nextSetup = 90;
}

if (keyboard_check_pressed(ord("9")))
{
    winState = 1;
    t = 0;
    setup = 30;
    nextSetup = 90;
}
