if (state == STATE_LEVEL_PLAY)
{
    if (!checkPointScroll)
    {
        if (instance_exists(o29_Player))
        {
            repeat (3)
            {
                if (o29_Player.x >= (camera_get_view_x(view_get_camera(0)) + 210))
                    set_xview(camera_get_view_x(view_get_camera(0)) + 1);
            }
            
            if (camera_get_view_x(view_get_camera(0)) >= (room_width - 384))
                set_xview(room_width - 384);
        }
        
        if (instance_exists(o29_MotherShip))
        {
            o29_MotherShip.visible = true;
            
            if (camera_get_view_x(view_get_camera(0)) < (room_width - 384))
                o29_MotherShip.x = camera_get_view_x(view_get_camera(0)) + 8;
        }
    }
    else if (instance_number(o29_BossMonster) == 0)
    {
        with (o29_Player)
        {
            var checkpoint = instance_place(x, y, o29_Checkpoint);
            
            if (onGround && instance_exists(checkpoint))
            {
                if (!checkpoint.triggered)
                {
                    with (o29_Game)
                        scrSfx(soundCheckpoint, 80);
                    
                    other.checkPointID = checkpoint.id;
                    checkpoint.triggered = true;
                    
                    with (o29_Checkpoint)
                    {
                        if (id != checkpoint.id)
                            triggered = false;
                    }
                }
            }
        }
        
        if (instance_exists(o29_Player))
        {
            repeat (3)
            {
                if (o29_Player.x >= (camera_get_view_x(view_get_camera(0)) + 210))
                    set_xview(camera_get_view_x(view_get_camera(0)) + 1);
            }
            
            repeat (3)
            {
                if (o29_Player.x <= (camera_get_view_x(view_get_camera(0)) + 174))
                    set_xview(camera_get_view_x(view_get_camera(0)) - 1);
            }
            
            if (camera_get_view_x(view_get_camera(0)) >= (room_width - 384))
                set_xview(room_width - 384);
            
            if (camera_get_view_x(view_get_camera(0)) <= 0)
                set_xview(0);
        }
    }
}
