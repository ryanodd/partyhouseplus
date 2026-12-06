function scr18_EditDeleteTile(arg0, arg1)
{
    with (o18_PlayerEdit)
    {
        if (x == arg0 && y == arg1)
            instance_destroy();
    }
    
    with (o18__Block)
    {
        if (x == arg0 && y == arg1)
            instance_destroy();
    }
    
    with (o18_TileStar)
    {
        if (x == arg0 && y == arg1)
            instance_destroy();
    }
    
    with (obj_floor)
    {
        if (x == arg0 && y == arg1)
            instance_destroy();
    }
    
    with (o18_Rocks)
    {
        if (x == arg0 && y == arg1)
            instance_destroy();
    }
    
    with (o18__OneWay)
    {
        if (x == arg0 && y == arg1)
            instance_destroy();
    }
    
    with (o18_Door)
    {
        if (x == arg0 && y == arg1)
            instance_destroy();
    }
    
    with (o18_TileSwitch)
    {
        if (x == arg0 && y == arg1)
            instance_destroy();
    }
    
    with (o18_Frog)
    {
        if (x == arg0 && y == arg1)
            instance_destroy();
    }
}
