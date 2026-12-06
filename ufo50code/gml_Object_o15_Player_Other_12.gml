if (o15_Game.state == 0)
{
    muteBGM();
    o15_Game.state = 1;
    o15_Game.alarm[1] = -1;
    image_index = 0;
    o15_Game.signLevel++;
    
    if (o15_Game.level == 1)
    {
        instance_create(416, 5184, o15_RoomGen);
        instance_create(576, 5184, o15_RoomGen);
    }
    else if (o15_Game.level == 2)
    {
        instance_create(800, 5184, o15_RoomGen);
        instance_create(960, 5184, o15_RoomGen);
    }
    else if (o15_Game.level == 3)
    {
        if (o15_Game.key1 && o15_Game.key2 && o15_Game.key3)
        {
            instance_create(1184, 5184, o15_RoomGen);
            instance_create(1344, 5184, o15_RoomGen);
        }
    }
    
    var _xv = camera_get_view_x(view_get_camera(0));
    
    with (o15__Enemy)
    {
        if (x < (_xv + 384))
            instance_destroy();
    }
    
    with (o15__EnemyShot)
        instance_destroy();
}
