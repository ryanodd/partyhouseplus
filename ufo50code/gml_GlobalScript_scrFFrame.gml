function scrFFrame(arg0)
{
    if (instance_exists(oFFrame))
        exit;
    
    var fframe = instance_create_depth(x, y, 0, oFFrame);
    fframe.fSpeed = game_get_speed(gamespeed_fps);
    game_set_speed(arg0, gamespeed_fps);
}
