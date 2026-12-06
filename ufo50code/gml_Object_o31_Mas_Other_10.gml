if (keyboard_check_pressed(ord("1")))
{
    global.g31_level = 0;
    room_goto(level[global.g31_level]);
}

if (keyboard_check_pressed(ord("2")))
{
    global.g31_level = 1;
    room_goto(level[global.g31_level]);
}

if (keyboard_check_pressed(ord("3")))
{
    global.g31_level = 2;
    room_goto(level[global.g31_level]);
}

if (keyboard_check_pressed(ord("4")))
{
    global.g31_level = 3;
    room_goto(level[global.g31_level]);
}

if (keyboard_check_pressed(ord("5")))
{
    global.g31_level = 4;
    room_goto(level[global.g31_level]);
}

if (keyboard_check_pressed(ord("6")))
{
    muteBGM();
    scr31_StateSet(STATE_STAGE_END);
}

if (keyboard_check_pressed(ord("7")))
{
    for (var i = 0; i < 2; i++)
    {
        for (var j = 0; j < 5; j++)
            global.g31_powerup[i][j] = 0;
    }
    
    global.g31_ticket = 0;
}

if (keyboard_check_pressed(ord("8")))
{
    global.g31_life[0] = min(global.g31_life[0] + 1, 9);
    global.g31_life[1] = min(global.g31_life[1] + 1, 9);
}

if (keyboard_check_pressed(ord("9")))
{
    global.numPlayers = ++global.numPlayers % 2;
    room_restart();
}

if (keyboard_check_pressed(ord("0")))
{
    muteBGM();
    global.g31_ticket = 3;
    scr31_StateSet(STATE_MINIGAME_MENU);
}
