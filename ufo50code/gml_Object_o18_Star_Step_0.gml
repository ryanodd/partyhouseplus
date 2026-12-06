if (direction == 90)
{
    if (y < (camera_get_view_y(view_get_camera(0)) - 16))
    {
        x = camera_get_view_x(view_get_camera(0)) + 48;
        direction = 270;
    }
}
else if (y >= (camera_get_view_y(view_get_camera(0)) + 180))
{
    scrBGM(bgm18_stingWin, false);
    mute(sfx_polySpecial00);
    y = camera_get_view_y(view_get_camera(0)) + 180;
    o18__Game.t = 0;
    
    if (o18__Game.currLevel == 50)
    {
        with (o18_Flamingus)
        {
            sprite_index = s18_FlamingusEnd1;
            alarm[0] = 120;
        }
        
        with (o18__Game)
        {
            if (mapComplete[currLevel - 1] == 0)
                levelsCompleted += 1;
            
            mapComplete[currLevel - 1] = 1;
            t = 0;
            state = GAMESTATE_ENDING;
            
            if (levelsCompleted >= 50)
                scrWin(global.CHERRY_WIN);
            else
                scrWin(global.GOLD_WIN);
            
            scrSaveGame(0);
        }
    }
    else
    {
        with (o18__Game)
            state = GAMESTATE_VICTORY;
    }
    
    scrCreateBulletRing(oFX_StarRotate, x, y, 90, 10, 6);
    instance_create(camera_get_view_x(view_get_camera(0)) + 48, y, o18_Tree);
    
    with (o18_KoalaDad)
        sprite_index = s18_KoalaDadJoy;
    
    with (o18_KoalaMom)
        sprite_index = s18_KoalaMomJoy;
    
    with (o18_KoalaBaby)
        sprite_index = s18_KoalaBabyJoy;
    
    with (o18_Player)
    {
        if (o18__Game.playerType == 0)
            sprite_index = s18_PlayerStandD;
        else
            sprite_index = s18_Player2StandD;
        
        image_index = 0;
    }
    
    instance_destroy();
}
