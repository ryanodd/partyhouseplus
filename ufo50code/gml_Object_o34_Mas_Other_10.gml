if (keyboard_check_pressed(ord("1")))
    life[0] = 99;

if (keyboard_check_pressed(ord("2")))
    scroll = !scroll;

if (keyboard_check_pressed(ord("3")))
{
    with (oPlayer)
        powerLevel = ++powerLevel % 3;
}

if (keyboard_check_pressed(ord("5")))
{
    muteBGM();
    global.g34_loop = ++global.g34_loop % 2;
    global.g34_life[0] = 3;
    global.g34_score[0] = 0;
    room_restart();
}

if (keyboard_check_pressed(ord("8")))
    set_xview(14500);

if (keyboard_check_pressed(ord("9")))
    state = 80;
