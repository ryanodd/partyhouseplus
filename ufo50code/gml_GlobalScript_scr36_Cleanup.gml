function scr36_Cleanup()
{
    with (o36_Game)
    {
        for (var p = 0; p < 2; p++)
        {
            if (ds_exists(deck[p], ds_type_list))
            {
                ds_list_destroy(deck[p]);
                deck[p] = -1;
            }
        }
        
        if (ds_exists(draw_pile, ds_type_list))
        {
            ds_list_destroy(draw_pile);
            draw_pile = -1;
        }
        
        if (ds_exists(party, ds_type_list))
        {
            ds_list_destroy(party);
            party = -1;
        }
        
        if (ds_exists(store, ds_type_list))
        {
            ds_list_destroy(store);
            store = -1;
        }
        
        if (ds_exists(rolodex, ds_type_list))
        {
            ds_list_destroy(rolodex);
            rolodex = -1;
        }
        
        if (ds_exists(draw_pile_fetch, ds_type_list))
        {
            ds_list_destroy(draw_pile_fetch);
            draw_pile_fetch = -1;
        }
        
        if (ds_exists(draw_pile_fetch_sort, ds_type_list))
        {
            ds_list_destroy(draw_pile_fetch_sort);
            draw_pile_fetch_sort = -1;
        }
        
        if (ds_exists(booted, ds_type_list))
        {
            ds_list_destroy(booted);
            booted = -1;
        }
        
        for (var i = 0; i < 6; i++)
        {
            if (ds_exists(scenario[i], ds_type_list))
            {
                ds_list_destroy(scenario[i]);
                scenario[i] = -1;
            }
        }
    }
}
