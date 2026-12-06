function scr08_Cleanup()
{
    with (o08_Mas)
    {
        if (ds_exists(dsBalloon, ds_type_list))
        {
            ds_list_destroy(dsBalloon);
            dsBalloon = -1;
        }
    }
}
