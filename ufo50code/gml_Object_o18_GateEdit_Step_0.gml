if (instance_exists(o18_TileSwitchEdit))
{
    if (o18_TileSwitchEdit.pressed)
    {
        open = 1;
    }
    else if (o18_TileSwitchPlay.pressed)
    {
        if (val < 5)
            obj = instance_place(x, y - 16, o18_LevelWarp);
        else
            obj = instance_place(x, y + 16, o18_LevelWarp);
        
        if (instance_exists(obj))
        {
            if (obj.completed == 0)
                open = 1;
            else
                open = 0;
        }
        else
        {
            open = 0;
        }
    }
    else
    {
        open = 0;
    }
}
else
{
    open = 0;
}
