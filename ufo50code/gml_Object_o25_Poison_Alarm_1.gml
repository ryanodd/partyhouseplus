if (!verify(o25__Game))
    exit;

if (o25__Game.substate != -1 && o25__Game.substate != 100)
{
    if ((x + sprite_width) < (camera_get_view_x(view_get_camera(0)) + 192))
        x += 16;
    else if (x > (camera_get_view_x(view_get_camera(0)) + 192))
        x -= 16;
    
    alarm[1] = moveSpeed;
}
