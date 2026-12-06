if (keyboard_check_pressed(ord("1")))
{
    if ((camera_get_view_x(view_get_camera(0)) + 384) < room_width)
    {
        muteBGM();
        stateBgm = 0;
        event_user(1);
        currRoom++;
        currStage++;
        nview = currRoom * 384;
        set_xview(nview);
        rtrans = 2;
    }
}

if (keyboard_check_pressed(ord("2")))
{
    if (room == rm03_UFO_w1)
        room_goto(rm03_UFO_w2);
    else if (room == rm03_UFO_w2)
        room_goto(rm03_UFO_w3);
    else if (room == rm03_UFO_w3)
        room_goto(rm03_UFO_w4);
    else if (room == rm03_UFO_w4)
        room_goto(rm03_UFO_w5);
    else
        room_goto(rm03_UFO_w1);
}

if (keyboard_check_pressed(ord("3")))
{
    if (verify(o03_Ufo))
        instance_create(o03_Ufo.x, o03_Ufo.y, o03_eFurballBeam);
}

if (keyboard_check_pressed(ord("4")))
{
    global.g03_bonus = 50;
    coffeeCount = 10;
}
