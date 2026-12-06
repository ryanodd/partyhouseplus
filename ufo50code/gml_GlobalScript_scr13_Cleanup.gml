function scr13_Cleanup()
{
    with (o13_Game)
    {
        for (var p = 1; p <= 2; p++)
        {
            if (ds_exists(teamList[p], ds_type_list))
            {
                ds_list_destroy(teamList[p]);
                teamList[p] = -1;
            }
        }
    }
}
