function scr09_DestroyVisibleEnemies()
{
    var _xv = camera_get_view_x(view_get_camera(0));
    var _yv = camera_get_view_y(view_get_camera(0));
    
    with (o09__eGrunt)
    {
        if (hp <= 0)
            exit;
        
        if (x <= _xv)
            exit;
        
        if (x >= (_xv + 384))
            exit;
        
        if (y <= _yv)
            exit;
        
        if (y >= (_yv + 216))
            exit;
        
        countsAsKill = false;
        
        if (animState == UnknownEnum.Value_16 || animState == UnknownEnum.Value_13 || animState == UnknownEnum.Value_15)
        {
            hp = 0;
        }
        else if (state == -2 || state > -1)
        {
            event_user(0);
            instance_destroy();
        }
    }
}

enum UnknownEnum
{
    Value_13 = 13,
    Value_15 = 15,
    Value_16
}
