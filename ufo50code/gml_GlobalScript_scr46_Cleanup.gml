function scr46_Cleanup()
{
    with (o46_eBella)
    {
        if (ds_exists(dsBul, ds_type_list))
            ds_list_destroy(dsBul);
        
        dsBul = -1;
    }
    
    with (o46_eConductor)
    {
        if (ds_exists(dsCart, ds_type_list))
            ds_list_destroy(dsCart);
        
        dsCart = -1;
    }
    
    with (o46_eDinolord)
    {
        if (ds_exists(dsFlame, ds_type_list))
            ds_list_destroy(dsFlame);
        
        dsFlame = -1;
    }
}
