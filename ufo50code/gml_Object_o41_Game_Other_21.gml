if (keyboard_check_pressed(ord("0")))
{
    global.mmUpgrades[UP_SUPERSHRINK] = true;
    global.mmUpgrades[UP_PICKUPSPEED] = true;
    global.mmUpgrades[UP_CONTROLCREATURES] = true;
}

if (keyboard_check_pressed(ord("1")))
{
    with (o41_EntranceManual)
        visible = !visible;
    
    with (o41__ShrinkZone)
        visible = !visible;
    
    with (o41_Mini)
        debugSpy = !debugSpy;
    
    with (o41__Platform)
        visible = !visible;
    
    with (o41__Wall)
        visible = !visible;
}

if (keyboard_check_pressed(ord("2")))
{
    for (var i = 0; i < UP_NUM_UPGRADES; i++)
        global.mmUpgrades[i] = UP_LEVELS[i];
    
    global.mmHPmax = 10;
    global.mmHP = global.mmHPmax;
    global.mmThrowPower = 8;
    global.mmStars += 25;
    
    with (o41_Mini)
        scr41_PrepThrowBag(global.mmThrowPower);
}

if (keyboard_check_pressed(ord("3")))
{
    with (o41_Mini)
        debugJump = !debugJump;
}

if (keyboard_check_pressed(ord("4")))
    global.mmStars += 5;

if (keyboard_check_pressed(ord("5")))
{
    eventTracker[EVENT_KILLED_WATER_BEAR] = true;
    scr41_ReconcileEvents();
}

if (keyboard_check_pressed(ord("6")))
    eventTracker[EVENT_KNOB_OPEN] = true;

if (keyboard_check_pressed(ord("7")))
{
    if (global.mmLevel == LEVEL_MICRO)
        futureState = STATE_DOOR_MICRO;
}

if (keyboard_check_pressed(ord("8")))
    scr41_AdvanceClock(300);

if (keyboard_check_pressed(ord("9")))
{
    with (o41_GearFaceBoss)
        hp = 0;
}
