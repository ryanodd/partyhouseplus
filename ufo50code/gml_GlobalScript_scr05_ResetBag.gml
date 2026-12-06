function scr05_ResetBag()
{
    ds_list_clear(o05_Game.pieceBag);
    ds_list_add(o05_Game.pieceBag, 1, 2, 2, 2, 3, 3);
    scrShuffle(o05_Game.pieceBag);
    return true;
}
