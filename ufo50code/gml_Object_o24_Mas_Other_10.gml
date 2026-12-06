if (keyboard_check_pressed(ord("1")) || keyboard_check_pressed(ord("2")) || keyboard_check_pressed(ord("3")) || keyboard_check_pressed(ord("4")))
{
    if (keyboard_check_pressed(ord("1")))
        global.g24_warp--;
    
    if (keyboard_check_pressed(ord("2")))
        global.g24_warp++;
    
    if (keyboard_check_pressed(ord("3")))
        global.g24_warp -= 5;
    
    if (keyboard_check_pressed(ord("4")))
        global.g24_warp += 5;
    
    global.g24_warp = clamp(global.g24_warp, 0, 16);
    global.g24_xSpawn = xDebugWarp[global.g24_warp];
    global.g24_ySpawn = yDebugWarp[global.g24_warp];
    global.g24_score = 0;
    global.g24_scoreDrop = 0;
    global.g24_deaths = 1;
    global.g24_time = 150;
    room_restart();
}

if (keyboard_check_pressed(ord("7")))
{
    with (o24_Player)
        weaponCurr = scrWrap(weaponCurr + 1, 4);
}

if (keyboard_check_pressed(ord("8")))
    global.g24_deaths--;

if (keyboard_check_pressed(ord("9")))
    global.g24_deaths++;

if (keyboard_check_pressed(ord("0")))
{
    with (o24_eLord)
    {
        life = 0;
        plife = 0;
        instance_destroy();
    }
}
