function scr05_Cleanup()
{
    with (o05_Game)
    {
        ds_list_destroy(pieceBag);
        pieceBag = -1;
        ds_list_destroy(townieBag);
        townieBag = -1;
    }
}
