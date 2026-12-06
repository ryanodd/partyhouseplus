if (y > (camera_get_view_y(view_get_camera(0)) + 216 + 32))
{
    mute(sfx_polyDrop00);
    
    if (global.g15_QuickRestart > 0)
    {
        o15_Game.substate = 3;
        miscCount = 10;
    }
    else
    {
        o15_Game.substate += 1;
    }
    
    instance_destroy();
}
