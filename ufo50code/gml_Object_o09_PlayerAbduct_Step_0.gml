if (!instance_exists(o09__Game))
    exit;

if (state == 0)
{
    vspeed = -1;
    
    if (y < (camera_get_view_y(view_get_camera(0)) - 48))
    {
        if (o09__Game.sector == 16)
        {
            with (o09__Game)
                mute(soundTractorBeamLoop);
            
            with (oGame)
                fadeOut = true;
            
            o09__Game.sector++;
        }
        
        instance_destroy();
    }
}
else
{
    miscCount -= 1;
    
    if (miscCount == 0)
    {
        scr09_RecreatePlayers();
        instance_destroy();
    }
}
