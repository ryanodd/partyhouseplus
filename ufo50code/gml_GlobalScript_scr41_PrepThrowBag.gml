function scr41_PrepThrowBag(arg0)
{
    ds_list_clear(throwBag);
    
    if (arg0 == 0)
        ds_list_add(throwBag, 0, 0, 0);
    
    if (arg0 == 1)
        ds_list_add(throwBag, 1, 0, 0);
    
    if (arg0 == 2)
        ds_list_add(throwBag, 1, 1, 0);
    
    if (arg0 == 3)
        ds_list_add(throwBag, 1, 1, 1);
    
    if (arg0 == 4)
        ds_list_add(throwBag, 2, 1, 1);
    
    if (arg0 == 5)
        ds_list_add(throwBag, 2, 2, 1);
    
    if (arg0 == 6)
        ds_list_add(throwBag, 2, 2, 2);
    
    if (arg0 == 7)
        ds_list_add(throwBag, 3, 3, 3);
    
    if (arg0 == 8)
        ds_list_add(throwBag, 4, 3, 3);
    
    scrShuffle(throwBag);
    throwIndex = 0;
}
