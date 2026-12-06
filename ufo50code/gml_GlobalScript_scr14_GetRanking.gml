function scr14_GetRanking(arg0)
{
    ranking = ds_list_create();
    ds_list_add(ranking, 0);
    
    if (currQ[1].qSpeed > @@array_get@@(currQ, ds_list_find_value(ranking, 0)).qSpeed)
        ds_list_insert(ranking, 0, 1);
    else
        ds_list_add(ranking, 1);
    
    if (currQ[2].qSpeed > @@array_get@@(currQ, ds_list_find_value(ranking, 0)).qSpeed)
        ds_list_insert(ranking, 0, 2);
    else if (currQ[2].qSpeed > @@array_get@@(currQ, ds_list_find_value(ranking, 1)).qSpeed)
        ds_list_insert(ranking, 1, 2);
    else
        ds_list_add(ranking, 2);
    
    returnQuibble = ds_list_find_value(ranking, arg0);
    ds_list_destroy(ranking);
    ranking = -1;
    return returnQuibble;
}
