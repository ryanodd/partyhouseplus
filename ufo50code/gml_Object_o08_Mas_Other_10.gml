if (keyboard_check_pressed(ord("0")))
    debugPowerShot = !debugPowerShot;

if (keyboard_check_pressed(ord("1")))
{
    if (global.gv08_stage != 0)
        global.gv08_wave = 0;
    else
        global.gv08_wave = scrWrap(global.gv08_wave + 1, 5);
    
    global.gv08_stage = 0;
    room_restart();
}

if (keyboard_check_pressed(ord("2")))
{
    if (global.gv08_stage != 1)
        global.gv08_wave = 0;
    else
        global.gv08_wave = scrWrap(global.gv08_wave + 1, 5);
    
    global.gv08_stage = 1;
    room_restart();
}

if (keyboard_check_pressed(ord("3")))
{
    if (global.gv08_stage != 2)
        global.gv08_wave = 0;
    else
        global.gv08_wave = scrWrap(global.gv08_wave + 1, 5);
    
    global.gv08_stage = 2;
    room_restart();
}

if (keyboard_check_pressed(ord("4")))
{
    if (global.gv08_stage != 3)
        global.gv08_wave = 0;
    else
        global.gv08_wave = scrWrap(global.gv08_wave + 1, 5);
    
    global.gv08_stage = 3;
    room_restart();
}

if (keyboard_check_pressed(ord("5")))
{
    if (global.gv08_stage != 4)
        global.gv08_wave = 0;
    else
        global.gv08_wave = scrWrap(global.gv08_wave + 1, 5);
    
    global.gv08_stage = 4;
    room_restart();
}

if (keyboard_check_pressed(ord("6")))
{
    global.gv08_wave = 0;
    global.gv08_stage = 5;
    room_restart();
}

if (keyboard_check_pressed(ord("7")))
{
    global.gv08_stage = 4;
    global.gv08_wave = 4;
    global.gv08_debugMax = true;
    room_restart();
}

if (keyboard_check_pressed(ord("8")))
{
    global.gv08_stage = 4;
    global.gv08_wave = 4;
    global.gv08_debugMax = true;
    
    for (var i = 0; i < 20; i++)
        global.gv08_score[i] = 100;
    
    room_restart();
}

if (keyboard_check_pressed(ord("9")))
{
    with (o08_Ufo)
        godmode = !godmode;
}
