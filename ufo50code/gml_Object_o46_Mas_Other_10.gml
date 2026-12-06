if (keyboard_check_pressed(ord("0")))
{
    with (oPlayer)
    {
        if (damaged != 9)
            damaged = 9;
        else
            damaged = 0;
    }
}

if (keyboard_check_pressed(ord("1")))
{
    global.g46_map = true;
    room_goto(rm46_PhotoShoot01);
}

if (keyboard_check_pressed(ord("2")))
{
    global.g46_map = true;
    room_goto(rm46_PhotoShoot02);
}

if (keyboard_check_pressed(ord("3")))
{
    global.g46_map = true;
    room_goto(rm46_PhotoShoot03);
}

if (keyboard_check_pressed(ord("4")))
{
    global.g46_map = true;
    room_goto(rm46_PhotoShoot04);
}

if (keyboard_check_pressed(ord("5")))
{
    global.g46_map = true;
    room_goto(rm46_PhotoShoot05);
}

if (keyboard_check_pressed(ord("6")))
{
    global.g46_map = true;
    room_goto(rm46_PhotoShoot06);
}

if (keyboard_check_pressed(ord("7")))
{
    global.g46_map = true;
    room_goto(rm46_PhotoShoot07);
}

if (keyboard_check_pressed(ord("8")))
{
    muteBGM();
    
    with (oPlayer)
        instance_destroy();
    
    with (oEnemy)
        instance_destroy();
    
    with (o46__eBulletPar)
        instance_destroy();
    
    endingType = 0;
    t = 0;
    state = 60;
}

if (keyboard_check_pressed(ord("9")))
{
    muteBGM();
    
    with (oPlayer)
        instance_destroy();
    
    with (oEnemy)
        instance_destroy();
    
    with (o46__eBulletPar)
        instance_destroy();
    
    endingType = 1;
    t = 0;
    state = 60;
}
