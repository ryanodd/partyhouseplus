function scr51_SaveGame(arg0)
{
    with (o51_Game)
    {
        if (arg0 == 0 || arg0 == 99)
        {
            with (o51_Thing)
            {
                for (var i = 0; i < 3; i++)
                {
                    var _key = object_get_name(object_index) + string(xstart) + string(ystart) + string(i);
                    scrWriteReal(_key, saveState[i]);
                }
            }
            
            return false;
        }
        else if (arg0 == 1)
        {
            with (o51_Thing)
            {
                for (var i = 0; i < 3; i++)
                {
                    var _key = object_get_name(object_index) + string(xstart) + string(ystart) + string(i);
                    saveState[i] = scrReadReal(_key, 0);
                }
            }
        }
    }
}
